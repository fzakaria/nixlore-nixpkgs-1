From: "myned" <myned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Temporary ABI incompatibility between plugins built for upstream rofi and rofi-wayland
Date: Wed, 03 Jul 2024 20:51:36 +0000
Message-ID: <298539.c2207257239@nixpkgs.nixlore.dev>
In-Reply-To: <298539@nixpkgs.nixlore.dev>
References: <298539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298539#issuecomment-2207257239
X-GitHub-Login: myned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sdaqo 

A collision is likely due to different derivations of rofi being used in your configuration, which is not this issue:

/nix/store/**yi64...**-rofi-1.7.5+wayland3/bin/rofi
/nix/store/**sr361...**-rofi-1.7.5+wayland3/bin/rofi

In this case, you may have references to `pkgs.rofi-wayland` that are not overridden to include plugins. I use the home-manager options instead of overrides myself, so I may be reading the situation incorrectly.
