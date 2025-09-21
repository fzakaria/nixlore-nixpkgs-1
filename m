From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Sun, 21 Sep 2025 12:15:22 +0000
Message-ID: <354137.rc2366204086@nixpkgs.nixlore.dev>
In-Reply-To: <354137.rc1891471706@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.rc1891471706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r2366204086
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -107,6 +107,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  makeFlags = [ ];

Going for 0 rebuilds is a valid reason to avoid mass rebuilds, as long as you promise to be on hand to clean up the rebuild-avoidance on staging after the changes end up there (which happens within 6 hours of merging to master).
