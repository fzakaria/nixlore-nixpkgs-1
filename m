From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: Downgrade Go to 1.22 until upstream supports 1.23
Date: Wed, 23 Oct 2024 02:13:14 +0000
Message-ID: <348925.rc1811667759@nixpkgs.nixlore.dev>
In-Reply-To: <348925.rc1811596982@nixpkgs.nixlore.dev>
References: <348925@nixpkgs.nixlore.dev> <348925.rc1811596982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348925#discussion_r1811667759
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12741,6 +12741,7 @@ with pkgs;
>  
>    inherit (callPackages ../servers/teleport {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
> +    buildGoModule = buildGo122Module;

> I don't think it's worth using different Go compiler versions on different arches.

Agreed, that would complicate the build for very little gain
