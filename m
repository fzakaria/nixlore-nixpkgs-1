From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 19 Oct 2025 16:20:01 +0000
Message-ID: <424188.rc2443383796@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2443383796
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,170 @@
> [...]
> +    group = mkOption {
> +      type = str;
> +      default = "rustical";
> +      description = "Group under which the rustical service runs.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

Admins might need this tool to set up principals.

```suggestion
  config = mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];

```
