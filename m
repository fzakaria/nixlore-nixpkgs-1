From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Tue, 17 Dec 2024 10:11:46 +0000
Message-ID: <365766.rc1888247792@nixpkgs.nixlore.dev>
In-Reply-To: <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev> <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766#discussion_r1888247792
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -29,6 +27,21 @@ python3Packages.buildPythonApplication rec {
> [...]
> +            owner = "Textualize";
> +            repo = "textual";
> +            rev = "refs/tags/v${version}";
> +            hash = "sha256-belpoXQ+CkTchK+FjI/Ur8v4cNgzX39xLdNfPCwaU6E=";
> +          };
> +        }
> +      );
> +    in

The standard from what I've seen is to declare these at the top right before the derivation, so basically in a `let..in` directly above `python3Packages.buildPythonApplication rec {`
