From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Sun, 25 Aug 2024 14:25:52 +0000
Message-ID: <328002.rc1730369502@nixpkgs.nixlore.dev>
In-Reply-To: <328002.rc1685524996@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.rc1685524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1730369502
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

Yes, #333799 and #334680 are both intended to provide a way to have "optional" sub-options, though they do both approach it in a totally different way. I haven't had time recently to continue work on #334680 but I may be able to soon.

I've also been considering other things that may be useful;
- A new `mkOption` argument that allows marking options as optional (similar to #333799, but on a per-option basis. Would likely have the same performance concerns.)
- An `isDefinedExplicitly` option attr, true when `isDefined`, but without using the `default`.


If you're dealing with one or two well-known optional sub-options, you may be able to work-around the issue by
1. Remove the sub-option's `default`
2. Add an `apply` function to the submodule option.
   This apply-function can filter out the sub-option values if the corresponding sub-option is undefined.

If the submodule option itself causes `getSubOptions` to always return options with defaults (I can't recall if it does), you may be able to work around this further by doing some work _within_ the submodule to produce a list of attrs to remove, and then in the option's `apply` function, you could remove the listed attrs, along with the list itself... Not ideal!
