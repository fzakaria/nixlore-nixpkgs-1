From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Thu, 25 Jul 2024 11:58:12 +0000
Message-ID: <328002.rc1691321870@nixpkgs.nixlore.dev>
In-Reply-To: <328002.rc1685524996@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.rc1685524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1691321870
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

> Filtering out `null` means that settings can't be "nulled out" if they have a non-empty default value in Vault.

right, this is an issue you've discussed in the past. maybe this has something to do with a `record` type you played around with at one point? my memory is a bit foggy...

> I don't know whether this is the case, or will be
> I haven't tested this, so it probably needs a bit of tweaking here or there, or maybe it's just not feasible.

i'm not sure this PR is the place for that type of experimentation - specifically i'm here to solve some real defects in this module (lack of flexibility, can't disable tcp in favour of unix sockets for example) in the standard and RFC accepted way

@roberth **is this answer acceptable as a resolution to this comment?**

> I haven't tested this, so it probably needs a bit of tweaking here or there, or maybe it's just not feasible.
> 
> Note the reference to `opt` instead of `cfg` and the logical implication operator `->`.
> 
> With this in place, you can and should remove the `nullOr`s and the `default`s, as well as the `submodule`s, so that `optOrTree` is actually a tree in those nodes.

without `submodule`s i don't think we get `freeformType`, do we? that is pretty important here

what you're saying is very interesting to me and i would love to hear more about this... please let me know if you have (or have seen) any examples relating to working with modules this way
