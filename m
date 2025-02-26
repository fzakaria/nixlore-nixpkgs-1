From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 03:44:03 +0000
Message-ID: <385143.rc1970856673@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970856673
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                  If the required builds do not pass with it, then the current build will be
> +                  done with the last known working path of nixpkgs, still using this function.
> +                '';
> +                type = lib.types.functionTo lib.types.pkgs;
> +              };
> +
> +              options.requireBuilds = lib.mkOption {
> +                example = "pkgs: with pkgs; [ home-assistant matrix-synapse ]";

```suggestion
                example = lib.literalExpression "pkgs: with pkgs; [ home-assistant matrix-synapse ]";
```
