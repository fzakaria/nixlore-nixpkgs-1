From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 07 Jul 2024 13:03:48 +0000
Message-ID: <294504.rc1667689795@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1667689795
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

The non-JIT build now does not retain any references to `-dev` outputs of build inputs anymore. But the JIT build still has some in `.bc` files. IIRC, @Ma27 you added the JIT-stuff and removed the dependency on clang-wrapper from those files explicitly. Did you also try to remove those other references to -dev outputs, e.g. zlib, icu, etc...? AFAICT they all reference some header files, similar to the clang-wrapper case, but I have no idea whether those are actually used during JIT compilation?
