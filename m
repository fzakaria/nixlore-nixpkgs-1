From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.100 -> 1.11.102
Date: Mon, 09 Jun 2025 14:32:49 +0000
Message-ID: <410555.rc2135839802@nixpkgs.nixlore.dev>
In-Reply-To: <410555.patch.84458a3fcd32@nixpkgs.nixlore.dev>
References: <410555@nixpkgs.nixlore.dev> <410555.patch.84458a3fcd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410555#discussion_r2135839802
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -60,13 +66,21 @@ stdenv.mkDerivation (
>      # this shouldn't be in the closure just for unused scripts.
>      dontPatchShebangs = true;
>  
> +    configurePhase = ''
> +      mkdir -p node_modules/
> +      cp -r $offlineCache/node_modules/* node_modules/
> +      substituteInPlace package.json --replace-fail "tsx " "node node_modules/tsx/dist/cli.mjs "
> +    '';

```suggestion
    configurePhase = ''
      runHook preConfigure
      mkdir -p node_modules/
      cp -r $offlineCache/node_modules/* node_modules/
      substituteInPlace package.json --replace-fail "tsx " "node node_modules/tsx/dist/cli.mjs "
      runHook postConfigure
    '';
```
