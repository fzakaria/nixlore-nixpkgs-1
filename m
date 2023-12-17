From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: Use vendored version of `faad2`
Date: Sun, 17 Dec 2023 00:19:43 +0000
Message-ID: <274745.rc1428975868@nixpkgs.nixlore.dev>
In-Reply-To: <274745.patch.a2ce9baea079@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev> <274745.patch.a2ce9baea079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745#discussion_r1428975868
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,27 +1,26 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "aacgain";
>    version = "2.0.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "dgilman";
> -    repo = pname;
> +  src = fetchgit {

`fetchFromGitHub` with `fetchSubmodules = true` should normally work. Did you remove the old hash before building the package?
