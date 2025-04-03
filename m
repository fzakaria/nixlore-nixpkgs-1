From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Thu, 03 Apr 2025 18:45:37 +0000
Message-ID: <395804.rc2027559748@nixpkgs.nixlore.dev>
In-Reply-To: <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2027559748
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -52,7 +51,13 @@ mkYarnPackage rec {
> [...]
>      license = lib.licenses.mit;
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ shogo ];
> +    maintainers =
> +      with lib.maintainers;
> +      [
> +        shogo
> +        oluchitheanalyst

The CI checks are probably failing because there is no `oluchitheanalyst` in the maintainers list and this PR doesn't add it here, either. You could either wait for https://github.com/NixOS/nixpkgs/pull/395109 to be merged and for that to be added, or just don't set yourself as maintainer for this packages and do that in a later PR
