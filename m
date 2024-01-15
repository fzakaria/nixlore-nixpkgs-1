From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Mon, 15 Jan 2024 16:32:14 +0000
Message-ID: <274804.rc1452578713@nixpkgs.nixlore.dev>
In-Reply-To: <274804.rc1452536640@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.rc1452536640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1452578713
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -3,10 +3,23 @@
> [...]
> +let
> +  processManagers = if builtins.isList withPm then
> +    withPm
> +  else
> +    builtins.filter builtins.isString (builtins.split ":" withPm);
> +  withPm' = if processManagers != [ ] then builtins.concatStringsSep ":" processManagers else "no";
> +in
> +

I meant we could allow the strings in 24.05 but display a warning about only accepting lists in 24.11. This way it doesn't matter whether we're correct in assuming that nobody's using this out-of-tree
