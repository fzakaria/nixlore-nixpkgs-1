From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swhkd: init at unstable-2023-10-16
Date: Mon, 25 Dec 2023 22:02:03 +0000
Message-ID: <276788.rc1436158314@nixpkgs.nixlore.dev>
In-Reply-To: <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
References: <276788@nixpkgs.nixlore.dev> <276788.patch.5ea522dc0c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276788#discussion_r1436158314
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +let
> +  name = "swhkd";
> +  version = "30f25b5bf99df5f16d91b51a7bd397c1de075085";
> +  buildInputs = with pkgs; [ systemd ];

From what I glanced at upstream page, `systemd` should not be hard dependency.

Consider moving systemd-related stuff into separate output and adding `withSystemd` flag for the benefit of platforms that do not have systemd (e.g static platform).
