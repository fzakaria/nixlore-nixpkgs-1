From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 26 Jul 2024 21:34:29 +0000
Message-ID: <294504.rc1693624521@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1667689795@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1667689795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1693624521
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -53,10 +65,34 @@ let
> [...]
> +    outputChecks.out = {
> +      disallowedReferences = [ "dev" "doc" "man" ];
> +      disallowedRequisites = [
> +        stdenv'.cc
> +      ] ++ lib.optionals (!jitSupport) [
> +        # TODO: Can this and all the other -dev references for build inputs
> +        # safely be removed from all the -out/lib/bitcode/**/*.bc files?
> +        zlib.dev

fwiw currently running one of my postgresql instances with https://github.com/Ma27/nixpkgs/commit/1ce06ac7d9a2cfae6880da40f14abd6bcb68ceea on top of your patches (squashed and applied onto master to save a few builds) and it's looking good.

After examining the files, it indeed looks like a few header files being referenced here.
