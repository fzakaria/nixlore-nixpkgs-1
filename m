From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quantum-espresso: 6.6 -> 7.2
Date: Mon, 04 Dec 2023 16:08:28 +0000
Message-ID: <270650.rc1414134326@nixpkgs.nixlore.dev>
In-Reply-To: <270650.rc1414080739@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev> <270650.rc1414080739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650#discussion_r1414134326
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -1,41 +1,118 @@
> [...]
>  
> +assert ! blas.isILP64;
> +assert ! lapack.isILP64;
> +
> +let
> +  # "rev"s must exactly match the git submodule commits in the QE repo
> +  gitSubmodules = {
> +    devxlib = fetchgit {

Hu, it does! :smile: Buuuut somehow wrong. In this case I have to give the owner as the group and the group as the owner or the URL is wrong :sweat_smile:  Anyway; changed.
