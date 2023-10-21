From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 09:55:55 +0000
Message-ID: <262188.rc1367702088@nixpkgs.nixlore.dev>
In-Reply-To: <262188.rc1366932829@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.rc1366932829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1367702088
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/sdk-symlink.nix b/pkgs/development/compilers/flutter/sdk-symlink.nix
> @@ -6,6 +6,12 @@ let
>        name = "${flutter.name}-sdk-links";
>        paths = [ flutter flutter.sdk ];
>  
> +      # The final flutter binary is required to be a git repo.

I don't want to be relying on `.git` directories from any input derivations if we can avoid it. If we ever switch to using Flutter from `fetchFromGitHub` (which is feasible now that we fetch our own artifacts and a Nix-built engine is a WIP), this will break.
