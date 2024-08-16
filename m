From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digikam: wrap with exiftool, fix binary replacements
Date: Fri, 16 Aug 2024 20:33:22 +0000
Message-ID: <332614.rc1720321127@nixpkgs.nixlore.dev>
In-Reply-To: <332614.rc1719587393@nixpkgs.nixlore.dev>
References: <332614@nixpkgs.nixlore.dev> <332614.rc1719587393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332614#discussion_r1720321127
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
> @@ -181,12 +182,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        ]
>      })
>      qtWrapperArgs+=(--suffix DK_PLUGIN_PATH : ${placeholder "out"}/${kdePackages.qtbase.qtPluginPrefix}/digikam)
>      substituteInPlace $out/bin/digitaglinktree \
> -      --replace "/usr/bin/perl" "${perl}/bin/perl" \
> -      --replace "/usr/bin/sqlite3" "${sqlite}/bin/sqlite3"
> +      --replace "/usr/bin/perl" "${lib.getExe perl}" \
> +      --replace "/usr/bin/sqlite3" "${lib.getExe sqlite}"

file a new issue, please.
