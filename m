From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: pass system icons and fonts
Date: Sun, 12 Nov 2023 11:47:32 +0000
Message-ID: <262462.r1726225278@nixpkgs.nixlore.dev>
In-Reply-To: <262462@nixpkgs.nixlore.dev>
References: <262462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262462#pullrequestreview-1726225278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will not handle symlinks pointing to trees of symlinks (e.g. when using font collections produced with `buildEnv`) but I am not sure how common that is.

I also wonder about performance with large font libraries. I thought about using `nix-store --query --references` but that will not work for the `/run/current-system` paths directly, since they are not in Nix store. It would also pull in all dependencies, not just those referenced by icons/fonts. But I guess we can just address it by having NixOS generate `/run/current-system/sw/share/nix-flatpak/fonts.closure` if/when someone notices a performance degradataion.
