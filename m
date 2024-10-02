From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add NixOS containers (or other `loc`) to crucial warning context
Date: Wed, 02 Oct 2024 20:12:37 +0000
Message-ID: <345975.rc1785173627@nixpkgs.nixlore.dev>
In-Reply-To: <345975.patch.b7a7833006ee@nixpkgs.nixlore.dev>
References: <345975@nixpkgs.nixlore.dev> <345975.patch.b7a7833006ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345975#discussion_r1785173627
X-GitHub-Login: kjeremy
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

This sentence isn't clear to me as it related to `prefix`. Where exactly does that get set? Maybe an example here would be clearer.
