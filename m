From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: unbreak on darwin
Date: Sun, 22 Oct 2023 07:59:19 +0000
Message-ID: <262081.rc1367857584@nixpkgs.nixlore.dev>
In-Reply-To: <262081.rc1367747223@nixpkgs.nixlore.dev>
References: <262081@nixpkgs.nixlore.dev> <262081.rc1367747223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262081#discussion_r1367857584
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
> @@ -29,13 +28,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-d8AquOKdrPQHBhRG9o1GB18LpwlwQK6ZaM1gLAcjilM=";
>    };
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = lib.optionals (!stdenv.isDarwin) [

Better code forever is always preferable to avoiding rebuilds once, IMO.
