From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 23:47:33 +0000
Message-ID: <311394.rc1628567182@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1627477776@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1627477776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1628567182
X-GitHub-Login: SuperSandro2000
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

Yeah, that's true
