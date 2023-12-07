From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 12:58:16 +0000
Message-ID: <272563.rc1418926997@nixpkgs.nixlore.dev>
In-Reply-To: <272563.patch.435b0778e223@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.patch.435b0778e223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1418926997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -46,14 +54,26 @@ let
> [...]
> +      pkg-config
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      mupdf
> +    ];
> +
>      postPatch = ''
>        cd src-ui
>      '';

While we are at it, we should move this to the expected place right after the version and src inherit and before the npmDepsHash
