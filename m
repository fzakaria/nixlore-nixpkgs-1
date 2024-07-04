From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: do not confuse isStatic with hasSharedLibraries
Date: Thu, 04 Jul 2024 09:54:40 +0000
Message-ID: <324058.rc1665461671@nixpkgs.nixlore.dev>
In-Reply-To: <324058.rc1665386544@nixpkgs.nixlore.dev>
References: <324058@nixpkgs.nixlore.dev> <324058.rc1665386544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324058#discussion_r1665461671
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -269,14 +274,15 @@ let
> [...]
> +    # Currently uses Musl on Linux.
>      pkgsStatic = nixpkgsFun ({
>        overlays = [ (self': super': {
>          pkgsStatic = super';
>        })] ++ overlays;
>        crossSystem = {
>          isStatic = true;
> +        hasSharedLibraries = false;

Hm, perhaps adding a new `hasDynamicLinker` attribute and renaming `isStatic` to `hasStaticLibraries` (in addition to `hasSharedLibraries`) would be better (with appropriate asserts, i.e. `hasStaticLibraries || hasSharedLibraries`, `hasSharedLibraries -> hasDynamicLinker`)? 🤔

Though I agree with https://github.com/NixOS/nixpkgs/pull/324058#issuecomment-2206752646 and we probably shouldn’t have package properties (`isStatic`, `hasSharedLibraries`, etc) in platforms (and we have stdenv adapters like `makeStaticLibraries` that serve this purpose arguably better, although we don’t have `makeSharedLibraries` for some reason).
