From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.modules: Expose the freeform results readonly via '_module.freeformConfig'
Date: Thu, 03 Apr 2025 13:19:17 +0000
Message-ID: <390952.rc2026982607@nixpkgs.nixlore.dev>
In-Reply-To: <390952.rc2026967714@nixpkgs.nixlore.dev>
References: <390952@nixpkgs.nixlore.dev> <390952.rc2026967714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390952#discussion_r2026982607
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -228,6 +229,28 @@ let
> [...]
> +            # default = type.emptyValue.value or { };
> +            description = ''
> +              Read-only version of the freeform definitions. This includes all definitions that don't have matching options if the freeformType is set.
> +              Otherwise this is an empty attribute set.
> +            '';
> +            # Discards the value but keeps the definition
> +            # Which is then available via '.options._module.freeform.definitions'
> +            apply = _value: freeformConfig;

I used this to have both an option tree and a valid config.
Usually freeform definitions are only merged using the types `.merge` function. Which is different from normal option handling. (See how freeformConfig is produced)

With this pattern one can have both the final value in `config._module.freeformConfig` Which is the value that was added to `config` by unmateched definitions.

BUT at the same time have access to these raw definitions via an option -> `options._module.freeformConfig`

Do you have a better approach that allows both? I am totally open to it.

Alternative would be to expose `_module.freeformDefinitions` in parallel which is a bit more inconsistent. Using the option is something that is a well known api structure, which then has `definitions`
