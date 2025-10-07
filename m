From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 20:12:47 +0000
Message-ID: <416436.rc2411785064@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2411518640@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2411518640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411785064
X-GitHub-Login: musjj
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

Can you elaborate what you mean by being hard to update? The equivalent Debian packages upstream are always version-bumped together in lockstep, so this is a good sanity check in case a maintainer forgets to update one of the packages.
