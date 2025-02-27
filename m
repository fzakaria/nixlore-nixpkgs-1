From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)
Date: Thu, 27 Feb 2025 14:33:29 +0000
Message-ID: <378393.c2688140357@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393#issuecomment-2688140357
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built this just now on nixos (24.11) using this in my config:
```nix
environment.systemPackages = with pkgs; [
	xorg.xf86videointel
];

nixpkgs.overlays = [
	(self: super: {
		xorg = (super.xorg or { }) // {
		xf86videointel = super.xorg.xf86videointel.overrideAttrs (attrs: {
		  # the update script only works with released tarballs :-/
		  name = "xf86-video-intel-2024-05-06";
		  src = pkgs.fetchFromGitLab {
		    domain = "gitlab.freedesktop.org";
		    group = "xorg";
		    owner = "driver";
		    repo = "xf86-video-intel";
		    rev = "ce811e78882d9f31636351dfe65351f4ded52c74";
		    sha256 = "sha256-PKCxFHMwxgbew0gkxNBKiezWuqlFG6bWLkmtUNyoF8Q=";
		  };
		  buildInputs = attrs.buildInputs ++ [ pkgs.xorg.libXScrnSaver pkgs.xorg.libXv pkgs.xorg.pixman pkgs.xorg.utilmacros ];
		  nativeBuildInputs = attrs.nativeBuildInputs ++ [pkgs.autoreconfHook ];
		  configureFlags = [ "--with-default-dri=3" "--enable-tools" ];
		  patches = [ ./use_crocus_and_iris.patch ];

		  meta = attrs.meta // {
		    platforms = ["i686-linux" "x86_64-linux"];
		  };
		});
		};
	})
];
```

Which is the exact same derivation that was included in my PR.

Can you send me logs of the build process failing? I suppose I will have to create a new PR for this to be merged again once it is fixed. Thanks!
