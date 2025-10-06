From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Mon, 06 Oct 2025 20:11:19 +0000
Message-ID: <416436.rc2408313950@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.63318942338c@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.63318942338c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2408313950
X-GitHub-Login: dtomvan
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

I think it's appropriate instead to put all packages into one, `plasticscm-client` (which probably would merit a toggle for `guiSupport` or something), where you use `let ... in` to set the version once as a single source of truth.
