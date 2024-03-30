From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 30 Mar 2024 22:49:26 +0000
Message-ID: <297434.c2028487902@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2028487902
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why a TTY display manager would required xorg, but this
> is why I'm not going to use it even though I like it.

It is not an issue on ly, but nixos modules. Wayland sessions and
xsessions (desktop files) are generated in services.xserver.displayManager
module (<nixpkgs>/services/x11/display-manager/default.nix defines
options.services.xserver.displayManager.sessionData).
Without xserver, no desktop files on wayland is generated currently.
