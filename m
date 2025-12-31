From: "willruggiano" <willruggiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 31 Dec 2025 16:13:05 +0000
Message-ID: <376299.rc2655604648@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2654471605@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2654471605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2655604648
X-GitHub-Login: willruggiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -502,6 +502,142 @@ Changes can include workarounds or bug fixes to existing PNPM issues.
> [...]
> +    runHook postBuild
> +  '';
> +}
> +```
> +
> +#### Additional Bun Commands and settings {#javascript-bun-extraCommands}
> +
> +If you require setting an additional Bun configuration setting (such as `--dry-run` or similar),

Read the pnpm documentation more carefully. The only thing you really need to change here is using a providing a different example - as @kuflierl points out setting preBunInstall to --dry-run is not only misleading but incorrect - and certainly not what the pnpm section says:

```nix
{
  prePnpmInstall = ''
    pnpm config set dedupe-peer-dependents false
  '';
  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) prePnpmInstall;
    # ...
  };
}
```

`pnpm config` is a command; `dedupe-peer-dependents` is a setting. Bun doesn't have an equivalent of the `pnpm config` command, only bunfig.toml (for settings)
