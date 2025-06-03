From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 08:36:07 +0000
Message-ID: <413463.rc2123136693@nixpkgs.nixlore.dev>
In-Reply-To: <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2123136693
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -867,13 +882,18 @@ in
> [...]
>                in
>                {
> -                path =
> -                  builtins.seq checkAssertion mkIf options.config.isDefined
> -                    config.config.system.build.toplevel;
> +                path = builtins.seq checkAssertion mkMerge [
> +                  (mkIf options.config.isDefined config.config.system.build.toplevel)
> +                  (mkIf (options.flake.value != null) "/nix/var/nix/profiles/per-container/${name}")

```suggestion
                  (mkIf (cfg.flake != null) "/nix/var/nix/profiles/per-container/${name}")
```

if this module is following usual conventions cfg would give you the configuration of this module so this would be the more idiomatic way. but i am looking at the lines above with mild concern that it's *not* the normal meaning of `config`.
