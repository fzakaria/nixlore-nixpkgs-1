From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0-unstable-2024-11-18 -> 0.12-unstable-2025-03-08
Date: Tue, 08 Apr 2025 19:58:04 +0000
Message-ID: <396950.rc2033933002@nixpkgs.nixlore.dev>
In-Reply-To: <396950.patch.420f521ddea2@nixpkgs.nixlore.dev>
References: <396950@nixpkgs.nixlore.dev> <396950.patch.420f521ddea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396950#discussion_r2033933002
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -29,14 +30,14 @@ let
> [...]
>      sourceRoot = "${src.name}/app";
>      dontNpmBuild = true;
>      installPhase = ''
>        cp -r . $out
>      '';
>    };
> -
> +  passthru.updateScript = unstableGitUpdater { };

This should be defined inside the `buildNpmPackage` block
