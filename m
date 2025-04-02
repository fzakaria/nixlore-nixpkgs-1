From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flake: fix `nix flake check --all-systems --no-build` again (again)
Date: Wed, 02 Apr 2025 19:52:57 +0000
Message-ID: <395558.rc2025492125@nixpkgs.nixlore.dev>
In-Reply-To: <395558.patch.837ff226bbd4@nixpkgs.nixlore.dev>
References: <395558@nixpkgs.nixlore.dev> <395558.patch.837ff226bbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395558#discussion_r2025492125
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -98,15 +98,26 @@
>  
>        checks = forAllSystems (
>          system:
> -        {
> -          tarball = jobs.${system}.tarball;
> -        }
> +        { }

This hunk is different from the original PR: https://github.com/NixOS/nixpkgs/pull/395520

It removes the tarball check from `x86_64-freebsd` systems because `rustc-wrapper` is marked as broken on that arch.
