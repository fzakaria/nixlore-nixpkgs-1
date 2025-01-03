From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 16:54:37 +0000
Message-ID: <370661.rc1901979230@nixpkgs.nixlore.dev>
In-Reply-To: <370661.rc1901970867@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.rc1901970867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1901979230
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11740,7 +11728,7 @@ with pkgs;
>      boost = boost178.override { enableShared = false; };
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>      stdenv = if stdenv.hostPlatform.isDarwin then
> -      darwin.apple_sdk_11_0.stdenv.override (old: {
> +      stdenv.override (old: {
>          hostPlatform = old.hostPlatform // { darwinMinVersion = "10.14"; };
>          buildPlatform = old.buildPlatform // { darwinMinVersion = "10.14"; };
>          targetPlatform = old.targetPlatform // { darwinMinVersion = "10.14"; };

I'll also check if I can clean up the mongodb expressions in another PR.
