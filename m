From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Sun, 25 Aug 2024 18:51:13 +0000
Message-ID: <328002.rc1730411896@nixpkgs.nixlore.dev>
In-Reply-To: <328002.rc1685524996@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.rc1685524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1730411896
X-GitHub-Login: MattSturgeon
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

Checking `isDefined` definitely makes sense when an option is deprecated, e.g. via `mkRenameOptionModule` or `mkRemovedOptionModule`.

For rfc42 it _could_ make sense to only include defined options in the generated/formatted output (alongside freeform definitions), but this would be better handled internally (e.g. #333799 or #334680).

I guess the issue you're hinting at is that once there's a definition somewhere, you can't use an override to _un_define it. However doesn't the same argument already apply to freeform definitions?

Regardless, I think I've sufficiently derailed this PR's discussions, so I'll try and refrain from further off-topic discussion 😀
