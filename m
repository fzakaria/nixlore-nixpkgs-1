From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Fri, 14 Mar 2025 22:11:20 +0000
Message-ID: <364135.rc1996354748@nixpkgs.nixlore.dev>
In-Reply-To: <364135.patch.3e3b77473259@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.patch.3e3b77473259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1996354748
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
> @@ -0,0 +1,162 @@
> [...]
> +      }
> +    ];
> +
> +    systemd.services.pinchflat = {
> +      description = "pinchflat";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [

I don't really see why yt-dlp / apprise are both here and in the package runtimeDeps. Package runtimeDeps should be enough?
