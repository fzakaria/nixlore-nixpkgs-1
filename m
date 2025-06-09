From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: migrate to pkgs/by-name
Date: Mon, 09 Jun 2025 15:07:47 +0000
Message-ID: <415070.rc2135905882@nixpkgs.nixlore.dev>
In-Reply-To: <415070.rc2135898858@nixpkgs.nixlore.dev>
References: <415070@nixpkgs.nixlore.dev> <415070.rc2135898858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415070#discussion_r2135905882
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-not-found/package.nix b/pkgs/by-name/co/command-not-found/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  replaceVarsWith,
> +  perl,
> +  dbPath ? null,
> +}:
> +replaceVarsWith rec {

Sure!

By the way, the manual generation failed.  `nix-build ci -A manual-nixos --argstr system x86_64-linux`

```
       >        error: attribute 'command-not-found' missing
       >        at /nix/store/rk8wb846907wjncg6fc2ns0rx2gwnzc7-nixos/modules/programs/command-not-found/command-not-found.nix:35:17:
       >            34|     dbPath = lib.mkOption {
       >            35|       default = pkgs.command-not-found.passthru.dbPath;
       >              |                 ^
       >            36|       description = ''
       > Cacheable portion of option doc build failed.
       > Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.
       >
       > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
```
