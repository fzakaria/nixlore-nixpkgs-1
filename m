From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix libGL.so.1 access for 3d acceleration
Date: Wed, 04 Jun 2025 04:23:09 +0000
Message-ID: <409005.c2938436141@nixpkgs.nixlore.dev>
In-Reply-To: <409005@nixpkgs.nixlore.dev>
References: <409005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409005#issuecomment-2938436141
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any progress on this MR?

Well, it works for me. I've been using it for several weeks now. Updating my NixOS config results in rebuilding (which takes ~60min for VirtualBox *sigh*). This is how I use it (I'm using my local checkout but you may simply point to the revision):

```nix
# flake.nix:
inputs.nixpkgs-local.url = "git+file:/home/rolf/src/nixpkgs?ref=virtualbox-pull&shallow=1";

# configuration.nix
virtualisation.virtualbox.host.enable = true;
virtualisation.virtualbox.host.enableHardening = false;
virtualisation.virtualbox.host.package = pkgs-local.virtualbox; # pkgs-local is the import input from the flake, of course.
users.extraGroups.vboxusers.members = [ "rolf" ];

```
