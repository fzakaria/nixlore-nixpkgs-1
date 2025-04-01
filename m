From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Tue, 01 Apr 2025 07:14:29 +0000
Message-ID: <394620.rc2022281985@nixpkgs.nixlore.dev>
In-Reply-To: <394620.patch.36a43399ea83@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev> <394620.patch.36a43399ea83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#discussion_r2022281985
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/judy/package.nix b/pkgs/by-name/ju/judy/package.nix
> @@ -17,7 +17,11 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>    depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
> -  patches = [ ./cross.patch ];
> +  patches = [
> +    ./cross.patch
> +    # Fix reproducible timestamps; remove on next version bump.

why should it be removed on the next version bump? I think you mentioned you don't expect it to be accepted upstream?
