From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: add zsh completion
Date: Mon, 19 May 2025 15:47:53 +0000
Message-ID: <408749.rc2096034616@nixpkgs.nixlore.dev>
In-Reply-To: <408749.rc2096016383@nixpkgs.nixlore.dev>
References: <408749@nixpkgs.nixlore.dev> <408749.rc2096016383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408749#discussion_r2096034616
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -79,6 +79,8 @@ buildNpmPackage rec {
>      # leave dangling symlinks behind. They can be safely removed, because their source is
>      # bundled via webpack and thus not needed at run-time.
>      rm -rf $out/lib/node_modules/@bitwarden/clients/node_modules/{@bitwarden,.bin}
> +    # Generate shell compeltion
> +    installShellCompletion --cmd bw --zsh <($out/bin/bw completion --shell zsh)

zsh the only supported shell for `bw completion`
```text
$ bw completion --help

bw completion --help
Usage: bw completion [options]

Generate shell completions.

Options:
  --shell <shell>  Shell to generate completions for.
  -h, --help       display help for command

  Notes:

    Valid shells are `zsh`.

  Examples:

    bw completion --shell zsh


```
