From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Mon, 03 Mar 2025 13:28:21 +0000
Message-ID: <383728.c2694389601@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2694389601
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when all we have to do is wait a while for Ghostty to support loading configuration from a config file in /etc or some other global configuration mechanism. 

I'm still a bit confused by us needing to "wait" on this. Writing a file to /etc and passing this command line argument each have their own tradeoffs: the former is very fragile and not portable (as in you need to be using the module to apply the configuration, and the store path produced won't always be using that configuration), but easier to implement on our end. The latter obviously introduces a more of a maintenance burden, but *is* portable (and could be easily re-used in `nix-darwin` or even `home-manager` for example), allows users to ensure a given `ghostty` is always using a given configuration, and have an easier time in making changes to our wrapper for themselves without rebuilding *all* of `ghostty`

FWIW, there are also many other programs in Nixpkgs use a similar technique, like [Chromium](https://github.com/NixOS/nixpkgs/blob/ba8dc49f2f304891182ec3a8684e66ced7812c3c/pkgs/applications/networking/browsers/chromium/default.nix#L179-L181), the [Neovim wrapper](https://github.com/NixOS/nixpkgs/blob/ba8dc49f2f304891182ec3a8684e66ced7812c3c/pkgs/applications/editors/neovim/wrapper.nix), and [reposilite](https://github.com/NixOS/nixpkgs/blob/ba8dc49f2f304891182ec3a8684e66ced7812c3c/pkgs/by-name/re/reposilite/package.nix#L36-L39); there are even entire community projects [based around using wrappers for configuration](https://github.com/viperML/wrapper-manager)
