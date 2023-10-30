From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lpd8editor: init at v0.0.16
Date: Mon, 30 Oct 2023 21:00:07 +0000
Message-ID: <264389.rc1376794896@nixpkgs.nixlore.dev>
In-Reply-To: <264389.patch.668812e47087@nixpkgs.nixlore.dev>
References: <264389@nixpkgs.nixlore.dev> <264389.patch.668812e47087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264389#discussion_r1376794896
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lpd8editor/default.nix b/pkgs/applications/audio/lpd8editor/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, qt5
> +, stdenv
> +, git
> +, fetchFromGitHub
> +, cmake
> +, alsaLib

The reason CI fails is because it runs with `config.allowAliases = false`, which removes all aliased attributes (defined in [`aliases.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/aliases.nix)). And then `callPackage` can't find the `alsaLib` attribute. Really bad error message unfortunately :sweat_smile: 

The solution is to use the non-alias attribute, `alsa-lib` in this case.
