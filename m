From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Sun, 25 Aug 2024 13:55:24 +0000
Message-ID: <328002.rc1730360430@nixpkgs.nixlore.dev>
In-Reply-To: <328002.rc1685524996@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.rc1685524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1730360430
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -6,41 +6,31 @@ let
> [...]
> -        telemetry {
> -          ${cfg.telemetryConfig}
> -        }
> -      ''}
> -    ${cfg.extraConfig}
> -  '';
> +  format = pkgs.formats.json {};
> +  configFile = format.generate "vault.hcl.json" (filterAttrsRecursive (_: v: v != null) cfg.settings);

This is unfortunately a bit of a known hole with RFC42, I believe https://github.com/NixOS/nixpkgs/pull/334680 set out to address it (cc @MattSturgeon)

But for this specific PR, unless there's actually a dire need to be able to set `null` to override vault, I think the current code is fine.
