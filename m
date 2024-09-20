From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Fri, 20 Sep 2024 12:03:11 +0000
Message-ID: <341407.rc1768475589@nixpkgs.nixlore.dev>
In-Reply-To: <341407.rc1767548014@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev> <341407.rc1767548014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#discussion_r1768475589
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
> @@ -32,7 +32,7 @@ pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}" {
>    nativeBuildInputs = [
>      nix
>      pkgs.gitMinimal
> -  ] ++ lib.optional pkgs.stdenv.isLinux pkgs.inotify-tools;
> +  ] ++ lib.optional pkgs.stdenv.hostPlatform.isLinux pkgs.inotify-tools;

`hostPlatform` may just as easily be correct for `nativeBuildInputs`. I'd just mechanistically replace them. Mistakes are mistakes before *and* after, they are just more obvious after.

I'd guess in most cases it also sort of doesn't matter since the derivations don't cross compile to begin with or (as is the case here) don't really make sense to cross compile.
