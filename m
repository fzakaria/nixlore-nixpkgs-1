From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 31 Mar 2025 08:48:01 +0000
Message-ID: <394620.rc2020632284@nixpkgs.nixlore.dev>
In-Reply-To: <394620.rc2020433581@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev> <394620.rc2020433581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#discussion_r2020632284
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/judy/package.nix b/pkgs/by-name/ju/judy/package.nix
> @@ -17,7 +17,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>    depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
> -  patches = [ ./cross.patch ];
> +  patches = [
> +    ./cross.patch
> +    ./fix-source-date.patch

Thanks for the feedback, @drupol. I'll update with a comment now. As for upstreaming, the package is currently unmaintained upstream, so it might be hard to get this patch accepted unless someone takes up maintenance.
