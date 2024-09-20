From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Fri, 20 Sep 2024 11:32:33 +0000
Message-ID: <341407.rc1768443908@nixpkgs.nixlore.dev>
In-Reply-To: <341407.rc1767548014@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev> <341407.rc1767548014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#discussion_r1768443908
X-GitHub-Login: emilazy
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

Let’s maybe fix these patterns in another PR, as it doesn’t match the current behaviour and would disrupt the primary metric (almost no rebuilds) we can judge this PR’s safety by? At least now it will be obviously wrong.
