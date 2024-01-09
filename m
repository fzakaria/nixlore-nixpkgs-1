From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix darwin build
Date: Tue, 09 Jan 2024 22:17:37 +0000
Message-ID: <279907.rc1446679307@nixpkgs.nixlore.dev>
In-Reply-To: <279907.patch.445d1298a45f@nixpkgs.nixlore.dev>
References: <279907@nixpkgs.nixlore.dev> <279907.patch.445d1298a45f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279907#discussion_r1446679307
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3022,7 +3022,7 @@ with pkgs;
>    ### APPLICATIONS/TERMINAL-EMULATORS
>  
>    alacritty = callPackage ../applications/terminal-emulators/alacritty {
> -    inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
> +    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;

I’m surprised this works (because usually it results build failures due to mixed headers), but it builds for me.

If I want to use `overrideSDK`, I have to override `buildRustPackage`, which is considerably uglier.
