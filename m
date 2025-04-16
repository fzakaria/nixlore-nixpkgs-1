From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 16 Apr 2025 14:40:55 +0000
Message-ID: <398667.rc2047092300@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2047092300
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,108 @@
> [...]
> +        options = {
> +          enable = mkEnableOption "headplane-agent";
> +          package = mkPackageOption pkgs "headplane-agent" { };
> +          settings = mkOption {
> +            type = types.attrsOf [
> +              types.str
> +              types.bool
> +            ];

I don't think it's safe: according to https://github.com/tale/headplane/blob/main/docs/Headplane-Agent.md, this might contain secrets (_e.g._ `HEADPLANE_AGENT_TS_AUTHKEY`, or `HEADPLANE_AGENT_HP_AUTHKEY`), which would then be appear in cleartext in the store.

A safer approach is to require the path to a file on the filesystem, where the values are put (and with proper ACLs).

[types.path](https://nixos.org/manual/nixos/stable/#sec-option-types-basic) is more likely what we want to see here.
