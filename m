From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use new darwin SDK pattern
Date: Mon, 04 Nov 2024 20:05:12 +0000
Message-ID: <353685.rc1828316020@nixpkgs.nixlore.dev>
In-Reply-To: <353685.patch.0ea31d130cc5@nixpkgs.nixlore.dev>
References: <353685@nixpkgs.nixlore.dev> <353685.patch.0ea31d130cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353685#discussion_r1828316020
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2791,9 +2791,7 @@ with pkgs;
>  
>    ### APPLICATIONS/TERMINAL-EMULATORS
>  
> -  alacritty = callPackage ../applications/terminal-emulators/alacritty {
> -    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
> -  };
> +  alacritty = callPackage ../applications/terminal-emulators/alacritty { };

Could've removed this entirely and move the package to by-name.
