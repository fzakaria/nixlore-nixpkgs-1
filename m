From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdfarranger: Add macOS support
Date: Sat, 19 Oct 2024 21:18:04 +0000
Message-ID: <349832.rc1807479323@nixpkgs.nixlore.dev>
In-Reply-To: <349832.rc1807460851@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev> <349832.rc1807460851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832#discussion_r1807479323
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
> @@ -20,7 +21,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    [ wrapGAppsHook3 ]
> +    ++ lib.optionals pkgs.stdenv.isDarwin [
> +      pkgs.gettext
> +    ];
> +
> +  patchPhase =
> +    ''''
> +    + lib.optionals pkgs.stdenv.isDarwin ''

actually this should use optionalString, not optionals. I wonder how this slipped through nix-review...
