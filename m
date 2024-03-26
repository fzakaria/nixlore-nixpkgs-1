From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Tue, 26 Mar 2024 20:47:32 +0000
Message-ID: <296237.rc1540089763@nixpkgs.nixlore.dev>
In-Reply-To: <296237.patch.e87050dc70fd@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev> <296237.patch.e87050dc70fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#discussion_r1540089763
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -301,10 +299,11 @@ runTests {
>  
>    testMakeIncludePathWithPkgs = {
>      expr = (makeIncludePath [
> -      pkgs.openssl
> -      pkgs.zlib
> +      { dev = "/nix/store/bash"; }
> +      # lib.getOutput "dev" return out if "dev" is not found
> +      { out = "/nix/store/openssl"; }

```suggestion
      { dev = { outPath = "/nix/store/bash"; }; }
      # lib.getOutput "dev" return out if "dev" is not found
      { out = { outPath = "/nix/store/openssl"; }; }
```

this is more realistic, since `out` and `dev` will be almost-identical attrsets with the `outputName` and `outPath` fields changed.
