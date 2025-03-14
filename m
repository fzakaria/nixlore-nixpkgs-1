From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Fri, 14 Mar 2025 22:04:38 +0000
Message-ID: <375212.rc1996342164@nixpkgs.nixlore.dev>
In-Reply-To: <375212.patch.fb14d786b378@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev> <375212.patch.fb14d786b378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#discussion_r1996342164
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -67,6 +70,7 @@ let
>      passthru = {
>        jre = result;
>        home = result;
> +      bundle = "${result}/Library/Java/JavaVirtualMachines/${name-prefix}-${lib.versions.major finalAttrs.version}.jdk";

For correctness:
`result` should be swapped out for `finalAttrs.finalPackage`.
(Also, the old instances of `result` should probably get replaced as well.)

If you don't want to do this right now, it's fine. (It won't cause a rebuild if we do it in another PR) (Also, this change would be unrelated to the actual PR, so more reason not to do it now).
