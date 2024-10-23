From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Downgrade Go to 1.22 until upstream supports 1.23
Date: Wed, 23 Oct 2024 00:31:15 +0000
Message-ID: <348925.rc1811596982@nixpkgs.nixlore.dev>
In-Reply-To: <348925.patch.f7bd2f1572bc@nixpkgs.nixlore.dev>
References: <348925@nixpkgs.nixlore.dev> <348925.patch.f7bd2f1572bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348925#discussion_r1811596982
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12741,6 +12741,7 @@ with pkgs;
>  
>    inherit (callPackages ../servers/teleport {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
> +    buildGoModule = buildGo122Module;

Realistically we could do `if stdenv.hostPlatform.isx86_64 then buildGo122Module else buildGoModule` but I don't think it's worth using different Go compiler versions on different arches.
