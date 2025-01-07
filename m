From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] icu: fix icu-config `/bin/sh` configure impurity
Date: Tue, 07 Jan 2025 22:03:28 +0000
Message-ID: <371927.rc1906094109@nixpkgs.nixlore.dev>
In-Reply-To: <371927.patch.20998abef509@nixpkgs.nixlore.dev>
References: <371927@nixpkgs.nixlore.dev> <371927.patch.20998abef509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371927#discussion_r1906094109
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix b/pkgs/os-specific/darwin/apple-source-releases/ICU/package.nix
> @@ -36,6 +36,7 @@ let
>      ];
>  
>      preConfigure = ''
> +      sed -i -e "s|/bin/sh|${stdenv.shell}|" configure configure.ac

nit: Since `configure` is generated from `configure.ac`, either we can patch `configure.ac` (in `postPatch`) and use `autoreconfHook`, or we only need to patch `configure`; I don’t think we should need to patch both in any case. (No particular preference; the former seems more elegant to me but the latter is what the base ICU derivation already does.)
