From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Sun, 06 Jul 2025 00:15:56 +0000
Message-ID: <413463.rc2187855458@nixpkgs.nixlore.dev>
In-Reply-To: <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2187855458
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -867,13 +882,18 @@ in
> [...]
>                {
> -                path =
> -                  builtins.seq checkAssertion mkIf options.config.isDefined
> -                    config.config.system.build.toplevel;
> +                path = builtins.seq checkAssertion mkMerge [
> +                  (mkIf options.config.isDefined config.config.system.build.toplevel)
> +                  (mkIf (config.flake != null) "/nix/var/nix/profiles/per-container/${name}")
> +                ];

Technically you could use a normal `if` here inside an `mkIf` instead of the `mkMerge`, since it's not being used to determine whether an option is set at all. However, the code would look bad, so the way you did it is probably the best way.
