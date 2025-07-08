From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: remove dependency on pkg-config + add withMinimal flag
Date: Tue, 08 Jul 2025 03:01:09 +0000
Message-ID: <417581.c3047195977@nixpkgs.nixlore.dev>
In-Reply-To: <417581@nixpkgs.nixlore.dev>
References: <417581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417581#issuecomment-3047195977
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it would be a good idea to avoid adding a bunch of independent withFoo flags here that are unlikely to see much use

Are you sure? I think removing these flags would have the downside that overriding individual flags would not propagate as expected anymore.

For example, if I remove `withLibxcrypt` from the signature, the following statement further down in the expression
```
 LIBS = "${optionalString (!stdenv.hostPlatform.isDarwin && withLibxcrypt) "-lcrypt"}";
```
... would have to change to
```
 LIBS = "${optionalString (!stdenv.hostPlatform.isDarwin && libxcrypt != null && !withMinimal) "-lcrypt"}";
```
The consequence is that it would be harder to re-introduce libxcrypt via override.
Eg. `python3Minimal.override {libxcrypt = pkgs.libxcryp}` would break the build now, because `-lcrypt` is still not set.

Optimally the `withMinimal` flag would only be used as a meta attribute inside the function header to resolve to other attributes and not used elsewhere in the code.

Let me know if you still want me to remove these flags, and I'll do it.

## Naming

~~How about naming it `withMinimalFlavor`? I think the fact that package function args are un-typed and un-documented is bad enough. If at least all the boolean flags have the same prefix I consider it a step forwards.~~

EDIT: Looking at ffmpeg which has several flavors, I think it makes sense to follow the naming there and call it `withMinimalDeps`
