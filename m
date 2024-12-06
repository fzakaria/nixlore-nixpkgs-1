From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Fri, 06 Dec 2024 15:23:21 +0000
Message-ID: <347275.c2523485554@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-2523485554
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this compare to the already existing `nix bundle` command? They seem to serve similar purposes. Though it seems `nix bundle` never really took off.  I just find it a little bit odd we have a dedicated command for "building self-contained images" in the nix cli but nobody seems to use it :') 

I could e.g. imagine:

```
nix bundle --bundler images#amazon  .#nixosConfigurations.myconfig.config.system.build.toplevel
nix bundle --bundler images#digitalocean  .#nixosConfigurations.myconfig.config.system.build.toplevel
nix bundle --bundler images#docker  nixpkgs#nginx
```
