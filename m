From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 15 Nov 2024 17:52:43 +0000
Message-ID: <354836.rc1844251168@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1843600964@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1843600964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1844251168
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codespell/package.nix b/pkgs/by-name/co/codespell/package.nix
> @@ -1,10 +1,10 @@
> [...]
>  , fetchFromGitHub
>  , aspellDicts
> -, python3
> +, python3Packages
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {

Yes, this allows it to be put into the python3Packages set itself, which is needed to build several packages. If I didn't change this, the python version couldn't be overridden when it's added to python3Packages.
