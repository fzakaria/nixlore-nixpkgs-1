From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 6.0.0 -> 6.0.1
Date: Tue, 02 Jul 2024 04:05:54 +0000
Message-ID: <323945.rc1661794966@nixpkgs.nixlore.dev>
In-Reply-To: <323945.patch.4802ed07225c@nixpkgs.nixlore.dev>
References: <323945@nixpkgs.nixlore.dev> <323945.patch.4802ed07225c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323945#discussion_r1661794966
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxc/package.nix b/pkgs/by-name/lx/lxc/package.nix
> @@ -48,17 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    mesonFlags = [
>      "-Dinstall-init-files=false"
>      "-Dinstall-state-dirs=false"
>      "-Dspecfile=false"
> -    # re-enable when fixed https://github.com/lxc/lxc/issues/4427
> -    # "-Dtools-multicall=true"
> +    "-Dtools-multicall=true"
> +    "-Dtools=false"

Why not use `lib.strings.mesonBool`?
