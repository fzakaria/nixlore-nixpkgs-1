From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 06 May 2024 13:28:23 +0000
Message-ID: <290715.rc1591016158@nixpkgs.nixlore.dev>
In-Reply-To: <290715.rc1590279553@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev> <290715.rc1590279553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#discussion_r1591016158
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -24,54 +21,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    dontFixup = true;
> -    outputHashMode = "recursive";
> -    outputHash = {
> -      x86_64-linux = "sha256-bujlQxP6Lr3qPUDxYXKyb702ZJY/xbuCsu3wVDhcb+8=";
> -      aarch64-linux = "sha256-0kyjjttpXpFVhdza5NAjGrRn++qc/N5/u2dQl7VufLE=";
> -      x86_64-darwin = "sha256-Q37QJt/mhfpSguOlkJGKFTCrIOrpbG3OBwaD/Bg09Us=";
> -      aarch64-darwin = "sha256-wbfjzoGa/6vIlOOVX3bKNQ2uxzph3WSofo3MGXqA6yQ=";
> -    }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

> Could both of you try again?

CI seems totally green for `{aarch64,x86_64}-linux`, but there is a wierd error on `x86_64-darwin`.
