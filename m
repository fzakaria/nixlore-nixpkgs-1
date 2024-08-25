From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Sun, 25 Aug 2024 12:20:28 +0000
Message-ID: <328002.rc1730325082@nixpkgs.nixlore.dev>
In-Reply-To: <328002.rc1685524996@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.rc1685524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1730325082
X-GitHub-Login: aanderse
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

i ended up doing some experimenting with this because your point remains valid and very relevant to nixos modules in general

i found that `isDefined` describes whether a `default` value was set, not whether any value has been set - at least in the case of `submodule` and `getSubOptions`, which appeared to be required here

---

@infinisil as the author of RFC42 are you able to add anything to the conversation? specifically, in the scenario that we have a bunch of freeform options in a `settings` option is there a way to avoid using many `nullOr` types and then filtering them out? using a combination of `isOption` and `isDefined` doesn't seem to work as @roberth suggested it might

any and all feedback is appreciated 🙇‍♂️
