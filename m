From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tbb_{2022,2021,2020}: 2022.0.0 -> 2022.1.0; 2021.11.0 -> 2021.13.0; 2020.3 -> 2020.3.3; shorten name; move to by-name; disable manifold failing test for openscad-unstable
Date: Tue, 17 Jun 2025 07:18:38 +0000
Message-ID: <402480.rc2151511473@nixpkgs.nixlore.dev>
In-Reply-To: <402480.rc2150374942@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev> <402480.rc2150374942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480#discussion_r2151511473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2022_0.nix b/pkgs/development/libraries/tbb/2022_0.nix
> @@ -7,9 +7,9 @@
>    ninja,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "tbb";
> -  version = "2022.0.0";
> +  version = "2022.1.0";

Is there any reason to have the file name 2022_1.nix instead of 2022.nix besides just being just more steps to do?
Like... I would understand if a specific version were to be added besides what is existent, but to name it after the whole version does not make sense to me.
In the end, it's just more work to go through [all](https://github.com/NixOS/nixpkgs/actions/runs/15700348268/job/44233541100?pr=402480) [the](https://github.com/NixOS/nixpkgs/actions/runs/15700647609/job/44234456928?pr=402480) [files](https://github.com/NixOS/nixpkgs/actions/runs/15700731684/job/44234710954?pr=402480) that define it with that specific version, each time an update is done and prior version is not kept as well.
