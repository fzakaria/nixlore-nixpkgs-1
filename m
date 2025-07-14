From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add shell completions
Date: Mon, 14 Jul 2025 08:42:18 +0000
Message-ID: <424987.rc2204237616@nixpkgs.nixlore.dev>
In-Reply-To: <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
References: <424987@nixpkgs.nixlore.dev> <424987.patch.687e2d9ac086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424987#discussion_r2204237616
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -147,6 +147,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      mkdir -p $out/bin
>      install -Dm755 opencode $out/bin/opencode
>  
> +    ${lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''

According to the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#installshellfiles-installshellcompletion), `installShellFiles` must be included in `nativeBuildInputs`. When reviewing other packages, such as [`just`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ju/just/package.nix), I found a neat approach they use:

First, add these inputs:

```nix
{
  ...
  installShellFiles,
  installShellCompletions ? stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform,
}:
```

Then, conditionally add `installShellFiles` to `nativeBuildInputs` only if `installShellCompletions` is `true`. In our case:

```nix
nativeBuildInputs = [
  bun
  writableTmpDirAsHomeHook
] ++ lib.optional (installShellCompletions) installShellFiles;
```

Finally:

```suggestion
    ${lib.optionalString installShellCompletions ''
```
