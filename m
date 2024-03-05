From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Tue, 05 Mar 2024 12:27:23 +0000
Message-ID: <288644.c1978662367@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1978662367
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build: [pass.patch.txt](https://github.com/NixOS/nixpkgs/files/14495137/pass.patch.txt), mostly by looking for [another package](https://github.com/NixOS/nixpkgs/blob/3c1f128a33e24b94021daceeb53f1d9fc77a4833/pkgs/applications/networking/nym/default.nix#L18) that deals with vergen: it's completely sidestepping it.  
I did run into two more small problems
* `cargo xtask` doesn't allow `--target`, but the nix rust hooks expect the build output to be in `target/$platform/release`.
* One of the integration test looks like it can't actually work on linux? Not sure.

Now, I don't think the resulting build output will work as is:
* It's missing the zluda binary
* `cargo xtask` creates some versioned `.so.123` files in `target/result` which aren't copied - not sure if required
* How would you actually use this? One might actually want a `useZluda` setting analogous to `useCuda` that builds packages with cuda support but links in the zluda libs instead?

So, more work remaining.
