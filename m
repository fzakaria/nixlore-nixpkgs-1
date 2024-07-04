From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdbook: 0.4.37 -> 0.4.40
Date: Thu, 04 Jul 2024 11:57:06 +0000
Message-ID: <324432.rc1665603098@nixpkgs.nixlore.dev>
In-Reply-To: <324432.rc1665592483@nixpkgs.nixlore.dev>
References: <324432@nixpkgs.nixlore.dev> <324432.rc1665592483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324432#discussion_r1665603098
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9744,7 +9744,7 @@ with pkgs;
>  
>    md2gemini = with python3.pkgs; toPythonApplication md2gemini;
>  
> -  mdbook = callPackage ../tools/text/mdbook {
> +  mdbook = callPackage ../by-name/md/mdbook/package.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreServices;
>    };

Yeah, the inherit is not working:

```
error:
       … while calling the 'abort' builtin
         at /nix/store/c3qy0g245qam7aqcg6p0p5qc9fgwgaj8-source/lib/customisation.nix:269:13:
          268|        # which is especially relevant with allowAliases = false
          269|        else abort "lib.customisation.callPackageWith: ${error}";
             |             ^
          270|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "CoreServices" at /nix/store/c3qy0g245qam7aqcg6p0p5qc9fgwgaj8-source/pkgs/by-name/md/mdbook/package.nix:1'
```

I could modify it but it would not be backwards compatible with `.override`s, which is discouraged by the `pkgs/by-name/README.md`.
