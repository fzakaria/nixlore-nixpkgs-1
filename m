From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce.xfmpc: init at 0.3.1-2024-05-29
Date: Wed, 05 Jun 2024 11:34:14 +0000
Message-ID: <316510.rc1627581300@nixpkgs.nixlore.dev>
In-Reply-To: <316510.rc1627441465@nixpkgs.nixlore.dev>
References: <316510@nixpkgs.nixlore.dev> <316510.rc1627441465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316510#discussion_r1627581300
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "apps";
> +    repo = "xfmpc";
> +    rev = "cf40dffec6e9b80abb1f1aa6d7dceef4790173dc";
> +    hash = "sha256-moCWSLGBJuWM4/lRJi6D3w38iJeCntLo3Vl/eVfu7lw=";
> +  };
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    xfce4-dev-tools

> In `xdtAutogenPhase` I would [expect](https://gitlab.xfce.org/xfce/xfce4-dev-tools/-/blob/4bd037dbe567d9161e7a65108e31f955194a570b/scripts/xdt-autogen.in#L437) xdt-autogen to trigger autoreconf, do we have to keep `autoreconfHook` here triggering autoreconf twice?

You were right! Ended up using only `xdtAutogenPhase`.
