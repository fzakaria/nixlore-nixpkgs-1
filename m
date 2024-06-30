From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Sun, 30 Jun 2024 07:47:18 +0000
Message-ID: <323493.rc1660093899@nixpkgs.nixlore.dev>
In-Reply-To: <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.patch.875c9f044f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1660093899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +373,37 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +#### Additional PNPM Commands
> +If you require setting an additional PNPM configuration setting(such as `dedupe-peer-dependents` or similar),
> +set `extraPnpmCommands` to the right commands to run. For example:
> +```nix
> +...
> +pnpmDeps = pnpm.fetchDeps {
> +  ...
> +  extraPnpmCommands = ''

I'd name this `prePnpmInstall`, to make it similar to the `preInstall` hook, which can't be used in this example.

Another option, which can be implemented in addition is an interface like this:

```nix
# ...
pnpmDeps = pnpm.fetchDeps {
  # ...
  extraPnpmConfig = {
    dedupe-peer-dependants = "false";
  };
};
```

This should be easily implemented via something like this (not tested):

```nix
let 
  prePnpmInstall = lib.pipe [
    (lib.mapAttrsToList (n:v: "pnpm config set ${n} ${builtins.toString v}"))
    (lib.concatStringsSep "\n")
  ] extraConfig;
in
  stdenvNoCC.mkDerivation # ...
  # ...
    installPhase = ''
      # ...
    '';
  # ...
```

You could also combine both interfaces by allowing both a string `prePnpmInstall` and a declerative `extraPnpmConfig` attribute set.
