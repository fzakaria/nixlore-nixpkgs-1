From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Fri, 10 May 2024 05:09:41 +0000
Message-ID: <306516.rc1596260994@nixpkgs.nixlore.dev>
In-Reply-To: <306516.rc1596048656@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.rc1596048656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1596260994
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blenderfarm/package.nix b/pkgs/by-name/bl/blenderfarm/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +}:
> +let
> +
> +  # blenderfarm (client) will run from the current workdir.
> +  # It needs to create files there, so it cannot be in the nix store.
> +  # We also need to create some files there so it can work with its
> +  # server part.
> +  USERHOMEDIR = "~/blenderfarm";

Hm. Might be better to use something like `.local/share/blenderfarm` or `.local/state/blenderfarm` for that purpose then
