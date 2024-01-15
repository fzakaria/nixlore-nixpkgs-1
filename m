From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Mon, 15 Jan 2024 15:50:17 +0000
Message-ID: <274804.rc1452536640@nixpkgs.nixlore.dev>
In-Reply-To: <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1452536640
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

Can we actually reduce this to just using a list? This would simplify the code here.
I think we can get rid of the old string representation ("hydra:gforker"). The list version is nicer and cleaner. 
IMHO the backward compatibility is probably not very important here. I do not  think that very many people have ever used this override.
