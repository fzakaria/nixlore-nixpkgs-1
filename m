From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add NixOS containers (or other `loc`) to crucial warning context
Date: Sat, 09 Nov 2024 11:29:18 +0000
Message-ID: <345975.rc1835343871@nixpkgs.nixlore.dev>
In-Reply-To: <345975.rc1785173627@nixpkgs.nixlore.dev>
References: <345975@nixpkgs.nixlore.dev> <345975.rc1785173627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345975#discussion_r1835343871
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -299,6 +299,32 @@ in
> [...]
> +            Example:
> +            ```nix
> +            lib.warn
> +              "''${options.system.diagnostics.prefix} The options myOption and myOtherOption may conflict with each other. Check this  and perhaps do that."
> +              foo
> +            ```
> +
> +        Instead of setting ${options.system.diagnostics.prefix} directly, it is generally preferable to set the `prefix` parameter in the NixOS entrypoint, or (for this purpose) equivalently, to load NixOS into a submodule.

It's an argument in nixos/lib/eval-config.nix`

https://github.com/NixOS/nixpkgs/blob/e79b71782a4c64e1d01d1befde483565a096f6e3/nixos/lib/eval-config.nix#L31
