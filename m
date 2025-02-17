From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pex: 2.29.0 -> 2.33.1
Date: Mon, 17 Feb 2025 11:39:08 +0000
Message-ID: <382697.rc1958086574@nixpkgs.nixlore.dev>
In-Reply-To: <382697.patch.2f9691732e44@nixpkgs.nixlore.dev>
References: <382697@nixpkgs.nixlore.dev> <382697.patch.2f9691732e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382697#discussion_r1958086574
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -2,25 +2,56 @@
> [...]
>  }:
> +let
> +  # 4 binaries which require vendoring, as otherwise
> +  # the build system behind pex will attempt to fetch
> +  # them during at build time
> +  uv-trampoline = {
> +    aarch64-gui = fetchurl {
> +      url = "https://raw.githubusercontent.com/astral-sh/uv/refs/tags/0.5.29/crates/uv-trampoline/trampolines/uv-trampoline-aarch64-gui.exe";

Maybe move the version to a variable?
