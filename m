From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Sun, 20 Oct 2024 03:52:32 +0000
Message-ID: <342961.c2424529811@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2424529811
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw 2 failed builds, and 8 packages that couldn't build as a result of those, on x86_64-linux. `gnome-control-center` and `falkon` both failed to build, and that left the total unbuilt package list at: `nome-control-center gnome-control-center.debug kdePackages.falkon kdePackages.falkon.debug kdePackages.falkon.dev kdePackages.falkon.devto ols phosh phosh-mobile-settings `

I'm able to build gnome-control-center, so I suspect that may have been due to your system timing out, which happened a lot. ~~Will investigate the kdePackages.falkon issue.~~ `kdePackages.falkon` is broken on master, thereby unrelated to this PR. Confirmed with `nix build github:NixOS/nixpkgs#kdePackages.falkon` and [hydra](https://hydra.nixos.org/build/274933896)
