From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Fri, 21 Jun 2024 02:09:27 +0000
Message-ID: <311156.rc1648329286@nixpkgs.nixlore.dev>
In-Reply-To: <311156.rc1648320578@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.rc1648320578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1648329286
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
> @@ -2,39 +2,41 @@
> [...]
>      git
>    ];
> -  checkPhase = "nosetests tests";
> -  doCheck = false; # seems to want a Git repository, but fetchgit with leaveDotGit also fails
> +  # doCheck = false;  # seems to want a Git repository, but fetchgit with leaveDotGit also fails
>    pythonImportsCheck = [ "citeproc" ];
>  
> -  meta = with lib; {

I've done it in a bunch of previous PRs and no one's been opposed to it, plus there's no reason to change it back since while not needed here, this is technically better. :shrug:
