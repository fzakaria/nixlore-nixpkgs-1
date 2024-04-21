From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: apply `documentation.nixos.options.warningsAreErrors` to nix eval as well
Date: Sun, 21 Apr 2024 15:40:06 +0000
Message-ID: <305767.rc1573830799@nixpkgs.nixlore.dev>
In-Reply-To: <305767.rc1573818773@nixpkgs.nixlore.dev>
References: <305767@nixpkgs.nixlore.dev> <305767.rc1573818773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305767#discussion_r1573830799
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -109,6 +109,7 @@ let
>          } ''
>            export NIX_STORE_DIR=$TMPDIR/store
>            export NIX_STATE_DIR=$TMPDIR/state
> +          export NIX_ABORT_ON_WARN=true

Given the [`manual-nixos.yml`](https://github.com/NixOS/nixpkgs/blob/6c0a5bef965318da037febf4114e4dfe52ada460/.github/workflows/manual-nixos.yml#L31) workflow uses non-flake CLI and the whole motivation behind this PR is improving the `manual-nixos.yml` workflow to be more useful, I lean towards simply adding `NIX_ABORT_ON_WARN` to `impureEnvVars` instead of adding a nixos options for it.

Thanks for your review!
