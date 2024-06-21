From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Fri, 21 Jun 2024 02:00:43 +0000
Message-ID: <311156.rc1648325257@nixpkgs.nixlore.dev>
In-Reply-To: <311156.rc1648320578@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.rc1648320578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1648325257
X-GitHub-Login: jonringer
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

I'm kind of aligned with https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1700396671. File-wide with usage is an anti pattern, but scoped to something like a meta block is probably harmless. Either way, don't have a strong preference as long we don't flip flop back and forth.
