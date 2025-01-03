From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 19:43:16 +0000
Message-ID: <370661.rc1902108915@nixpkgs.nixlore.dev>
In-Reply-To: <370661.rc1902086645@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.rc1902086645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1902108915
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -27,7 +27,10 @@ makeScopeWithSplicing' {
>      inherit (self) callPackage;
>      noExtraAttrs = set: lib.attrsets.removeAttrs set [ "extend" "override" "overrideScope" "overrideDerivation" ];
>    in (noExtraAttrs qt6) // {
> -  inherit stdenv;
> +  stdenv =
> +    lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2411)

I guess I don’t understand `oldestSupportedReleaseIsAtLeast`. Isn’t this just `true` unconditionally, even right now? I thought the idea was that you’d write something that becomes `true` after release so that unstable doesn’t throw up warnings that can’t be fixed on supported stable versions (so I assumed `2505` was the right thing).
