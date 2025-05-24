From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cubeb: update, modernize, remove lazy loading
Date: Sat, 24 May 2025 23:57:29 +0000
Message-ID: <410640.rc2106041259@nixpkgs.nixlore.dev>
In-Reply-To: <410640.patch.9d9fc4258d08@nixpkgs.nixlore.dev>
References: <410640@nixpkgs.nixlore.dev> <410640.patch.9d9fc4258d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410640#discussion_r2106041259
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -36,13 +37,25 @@ let
> [...]
> +  cubeb' = cubeb.overrideAttrs (old: {
> +    patches = (old.patches or [ ]) ++ [
> +      (fetchpatch {
> +        url = "https://github.com/PCSX2/pcsx2/commit/430e31abe4a9e09567cb542f1416b011bb9b6ef9.patch";
> +        stripLen = 2;
> +        hash = "sha256-bbH0c1X3lMeX6hfNKObhcq5xraFpicFV3mODQGYudvQ=";
> +      })
> +    ];

this strikes me as brittle, would you be willing to add `pcsx2` to `cubeb.passthru.tests` with a comment of it being due to supporting this patch?
