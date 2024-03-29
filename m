From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/darkhttpd: fails to bind to ipv4 because of --ipv6 argument
Date: Fri, 29 Mar 2024 16:32:45 +0000
Message-ID: <297010.c2027459752@nixpkgs.nixlore.dev>
In-Reply-To: <297010@nixpkgs.nixlore.dev>
References: <297010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297010#issuecomment-2027459752
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you opened an issue upstream?

No

> I don't really see how we can work around that other than blowing up with an assert.

We can detect if v4 or v6 is used (matching using regex with `builtins.match` ?) and add `--ipv6` flag based on that

> it should absolutely accept an ipv4 address even with ipv6 enabled

As i see in `--help`, `--ipv6` doesn't just enable ipv6, it means use ipv6 only i assume

```
--ipv6
	Listen on IPv6 address.
```

i also tested old versions of darkhttpd, it never seems to work that way, if `--ipv6` is used and ipv4 address provided via `--addr` it just fallbacks to ::

```shell
$ rm -f darkhttpd; gcc darkhttpd.c -o darkhttpd && ./darkhttpd . --addr 0.0.0.0 --port 8080 --no-server-id --ipv6
darkhttpd/1.13, copyright (c) 2003-2021 Emil Mikulic.
listening on: http://[::]:8080/
```

> Great work on the test though - any chance you can open a PR with that change with the ipv6 commented out?

I don't mind creating pr with it, but it think we should find solution to this issue first
