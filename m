From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Fri, 21 Nov 2025 16:56:28 +0000
Message-ID: <416436.rc2550403849@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2411518640@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2411518640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2550403849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  plasticscm-client-core-unwrapped,
> +  plasticscm-client-gui-unwrapped,
> +  plasticscm-theme,
> +}:
> +assert plasticscm-client-gui-unwrapped.version == plasticscm-client-core-unwrapped.version;
> +assert plasticscm-client-gui-unwrapped.version == plasticscm-theme.version;

We should instead write an update script which bumps both at the same time. Currently it is impossible to merge 2 PRs at the same time from r-ryantm which update the package, as that always hard fails.
