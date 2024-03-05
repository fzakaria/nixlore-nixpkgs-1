From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Tue, 05 Mar 2024 21:27:08 +0000
Message-ID: <281236.rc1513520671@nixpkgs.nixlore.dev>
In-Reply-To: <281236.patch.44cdc740713e@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev> <281236.patch.44cdc740713e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#discussion_r1513520671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -25,18 +25,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -      })
> +      ./change-webroot.diff
>      ];
> +    postPatch = ''
> +      substituteInPlace API/Services/DirectoryService.cs --replace "@NixKavitaBackendLib@" "$out/lib/kavita-backend/"
> +      substituteInPlace API/Startup.cs API/Services/LocalizationService.cs API/Controllers/FallbackController.cs \
> +        --replace "@NixKavitaWebRoot@" "${finalAttrs.frontend}/lib/node_modules/kavita-webui/dist/browser"
> +    '';

Please keep the subsituteAll, as it is more clean
