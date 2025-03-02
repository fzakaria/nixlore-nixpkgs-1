From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: add cryptsetup support
Date: Sun, 02 Mar 2025 08:00:19 +0000
Message-ID: <386257.c2692609943@nixpkgs.nixlore.dev>
In-Reply-To: <386257@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257#issuecomment-2692609943
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've thought through and poked at all the different cases here. Three questions for whether we should do this, given that `mount` and `umount` are setuid in /run/wrappers/bin:

1. Are we exposing our users to a security threat by default with this change?
2. Are we exposing our users to a security threat if they change the defaults?
3. Could we be exposing unwanted behavior if us or a user changes the defaults?

The answer is no for 1 and 2, and yes for 3:

1. The default doesn't change, `cryptsetup` support is still disabled by default.
2. While the attack surface of `util-linux` does increase if they turn it on, it also does not cause a security vulnerability, even if they replace their version of `util-linux` with a version with `cryptsetup` using an overlay. Still, to reduce attack surface, we are keeping it off by default.
3. Yes, LD_LIBRARY_PATH, OPENSSL_MODULES, and OPENSSL_CONF could be used to execute unwanted code if `mount` is being run as root, but not with setuid. However, if you're already running as root, presumably you are setting these variables correctly.

----

To justify 2, let's look at `"dlopen"` for `cryptsetupSupport` first. [This line](https://github.com/util-linux/util-linux/blob/master/libmount/src/hook_veritydev.c#L124) is where all the fun begins. If a user controls LD_LIBRARY_PATH, they can control the `dlopen` call. However, [per the manpage](https://man7.org/linux/man-pages/man8/ld.so.8.html#ENVIRONMENT), LD_LIBRARY_PATH is ignored for setuid binaries. Additionally, the [wrapper](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/wrapper.c#L189) clears it.

If `cryptsetupSupport` is set to `true`, OpenSSL is susceptible to OPENSSL_CONF and OPENSSL_MODULES being controlled to load an OpenSSL engine or module of the user's choice. To double check this, I did [this](https://github.com/numinit/nixpkgs/commit/54745c25e0920e81e460eb8c61215ad3b98f94e8#diff-983a090a8034b42ffcecf80d068783175dcfa51548c8a68e5f5bc0069890605cR70) (`nix-build -A nixosTests.mount` on that branch). Note that I had to loosen the permissions on /dev/mapper/control and /dev/loop* to get it to the correct codepath in cryptsetup. Even then though, OpenSSL [uses secure_getenv](https://github.com/openssl/openssl/blob/master/crypto/getenv.c#L91) ([manpage](https://linux.die.net/man/3/secure_getenv)) which returns NULL if the binary is setuid. Running as root directly, however, loaded the evil module via `mount`.

This points to two potential options for a default: `"dlopen"` or `false`. Considering that `util-linux` has had a long, venerable tradition of not being linked with libdl, the best option is probably false. However, as demonstrated previously, even if it's set to true or `"dlopen"`, in the worst case, even if the user is overlaying it for their entire system configuration, they won't be vulnerable. My usecase is putting it into an initrd, so false is good enough for me.
