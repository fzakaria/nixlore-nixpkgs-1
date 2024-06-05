From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 20:51:03 +0000
Message-ID: <311394.rc1628416877@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1627477776@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1627477776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1628416877
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -335,18 +335,27 @@ in rec {
> [...]
> -      out = (pkgs.writeShellScriptBin scriptName ''
> -        set -e
> -        ${text}
> -      '').overrideAttrs (_: {
> +      out = (
> +        if ! enableStrictShellChecks then
> +          pkgs.writeShellScriptBin scriptName ''
> +            set -e

Yeah but that can be done in another PR then. It can also cause breakage, especially `-u`.
