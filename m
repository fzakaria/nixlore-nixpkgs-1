From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Fri, 20 Sep 2024 11:48:52 +0000
Message-ID: <341407.rc1768460680@nixpkgs.nixlore.dev>
In-Reply-To: <341407.rc1767548014@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev> <341407.rc1767548014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#discussion_r1768460680
X-GitHub-Login: roberth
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

Good point, but maybe leave the bad ones as is, so they're easy to update in the follow-up PR? Or I guess this PR's diff could be used for that purpose. It's a bit more hidden, but about as good.

SGTM
