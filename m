From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Fri, 10 May 2024 02:56:36 +0000
Message-ID: <305316.rc1596194730@nixpkgs.nixlore.dev>
In-Reply-To: <305316.rc1595122989@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.rc1595122989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1596194730
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/wrapper.nix b/pkgs/by-name/xo/xonsh/wrapper.nix
> @@ -0,0 +1,26 @@
> [...]
> +  # configurable options
> +  extraPackages ? (ps: [ ]),
> +}:
> +
> +let
> +  inherit (xonsh.passthru) python3;
> +
> +  pythonEnv = python3.withPackages

It uses the same Python provided by `xonsh.passthru`.
