From: "nicobft" <nicobft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: File associations do not work on window managers other than Plasma 6
Date: Sun, 24 Aug 2025 09:52:55 +0000
Message-ID: <409986.c3217982330@nixpkgs.nixlore.dev>
In-Reply-To: <409986@nixpkgs.nixlore.dev>
References: <409986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409986#issuecomment-3217982330
X-GitHub-Login: nicobft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one-liner fixed it for me:

`environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";`

Don't forget to `nixos-rebuild switch` and `kbuildsycoca6`.

Pretty much the nix way, in my opinion.

@Treeways might be what you were wishing for
