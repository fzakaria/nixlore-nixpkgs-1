From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: set fonts.enableDefaultPackages which was previously set by environment.noXLibs
Date: Sun, 22 Sep 2024 14:33:28 +0000
Message-ID: <341734.rc1770568474@nixpkgs.nixlore.dev>
In-Reply-To: <341734.rc1759720057@nixpkgs.nixlore.dev>
References: <341734@nixpkgs.nixlore.dev> <341734.rc1759720057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341734#discussion_r1770568474
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
> @@ -21,6 +21,8 @@ with lib;
>  
>    environment.stub-ld.enable = false;
>  
> +  fonts.fontconfig.enable = false;

It’s `fonts.enableDefaultPackages`; it’s off by default, and set by e.g. `services.graphical-desktop.enable`. I think we could probably just drop this?
