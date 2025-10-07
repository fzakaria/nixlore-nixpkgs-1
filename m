From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 20:02:15 +0000
Message-ID: <416436.rc2411759766@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408313950@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408313950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411759766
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

I'm not really sure about this, they're inherently different packages that don't really depend on each other. Some people may only need the GUI application, some may only need the CLI application and others may want both.
