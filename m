From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Tue, 30 Jul 2024 18:39:33 +0000
Message-ID: <294504.rc1697412508@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1667689795@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1667689795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1697412508
X-GitHub-Login: wolfgangwalther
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

Just realized that you had actually used `nuke-refs` for the `.bc` files before. I had changed this to remove only the clang-wrapper reference in this PR - and then went on to ask whether using `nuke-refs` would be ok to use... reverted that part now and will stick with `nuke-refs` for the `.bc` files.
