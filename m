From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Mon, 15 Jan 2024 16:38:59 +0000
Message-ID: <274804.rc1452584835@nixpkgs.nixlore.dev>
In-Reply-To: <274804.rc1452536640@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.rc1452536640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1452584835
X-GitHub-Login: markuskowa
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

Sure, that is an option. Then we need a warning. 
Keep in mind that this also adds a maintenance burden as someone has to keep track of it and remove it later.
