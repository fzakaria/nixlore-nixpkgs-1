From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ags: 1.8.2 -> 2.2.1
Date: Tue, 14 Jan 2025 16:35:03 +0000
Message-ID: <373562.rc1915204122@nixpkgs.nixlore.dev>
In-Reply-To: <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
References: <373562@nixpkgs.nixlore.dev> <373562.patch.7bd40e30edc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373562#discussion_r1915204122
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -1,78 +1,105 @@
> [...]
> +    gappsWrapperArgs+=(
> +      --prefix NIX_GI_DIRS : "$(${datadirs})"
> +      --prefix PATH : "${lib.makeBinPath (bins ++ extraPackages)}"
> +    )
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
#308283
