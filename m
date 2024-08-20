From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Tue, 20 Aug 2024 10:47:10 +0000
Message-ID: <308475.rc1723105653@nixpkgs.nixlore.dev>
In-Reply-To: <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1723105653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xkb.nix b/nixos/modules/config/xkb.nix
> @@ -57,17 +57,29 @@ in
> [...]
> +        ''
> +          ${lib.optionalString (
> +            config.environment.sessionVariables ? XKB_CONFIG_ROOT
> +          ) "export XKB_CONFIG_ROOT=${config.environment.sessionVariables.XKB_CONFIG_ROOT}"}
> +          XKB_CONFIG_ROOT="$dir" xkbvalidate "$model" "$layout" "$variant" "$options"
> +          touch "$out"
> +        ''
> +    );

It would have been nice if this change which mostly includes indentation / formatting changes, would have been split to two commits, or perhaps even 3 - since the `lib.mkIf cfg.enable` part is also a real change, in contrast to the rest of the `system.checks` formatting changes.
