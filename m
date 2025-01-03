From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 19:01:21 +0000
Message-ID: <370661.rc1902079088@nixpkgs.nixlore.dev>
In-Reply-To: <370661.rc1902056409@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.rc1902056409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1902079088
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -27,7 +26,6 @@ makeScopeWithSplicing' {
>      inherit (self) callPackage;
>      noExtraAttrs = set: lib.attrsets.removeAttrs set [ "extend" "override" "overrideScope" "overrideDerivation" ];
>    in (noExtraAttrs qt6) // {
> -  inherit stdenv;

I think just `stdenv = lib.warn "qt6Packages.stdenv: this is going away!!" stdenv;` would do it, as long as there’s nothing else in the tree using it.
