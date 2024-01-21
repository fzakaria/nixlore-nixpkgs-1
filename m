From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper: expose a single, consistent libcxx
Date: Sun, 21 Jan 2024 10:53:20 +0000
Message-ID: <282221.rc1460807391@nixpkgs.nixlore.dev>
In-Reply-To: <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev> <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221#discussion_r1460807391
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -451,7 +449,7 @@ stdenv.mkDerivation {
>      ''
>      + optionalString useGccForLibs ''
>        echo "-L${gccForLibs}/lib/gcc/${targetPlatform.config}/${gccForLibs.version}" >> $out/nix-support/cc-ldflags
> -      echo "-L${gccForLibs_solib}/lib" >> $out/nix-support/cc-ldflags
> +      echo "-L${libcxx_solib}/lib" >> $out/nix-support/cc-ldflags

This needs to be the following, right?

```
      echo "-L${libcxx_solib}${optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}"}/lib" >> $out/nix-support/cc-ldflags
```
