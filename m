From: "diegs" <diegs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-cli: add fish completion
Date: Tue, 06 Feb 2024 22:30:12 +0000
Message-ID: <285364.rc1480616754@nixpkgs.nixlore.dev>
In-Reply-To: <285364.rc1480530750@nixpkgs.nixlore.dev>
References: <285364@nixpkgs.nixlore.dev> <285364.rc1480530750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285364#discussion_r1480616754
X-GitHub-Login: diegs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-cli/package.nix b/pkgs/by-name/gr/graphite-cli/package.nix
> @@ -28,6 +30,7 @@ buildNpmPackage rec {
>    postInstall = ''
>      installShellCompletion --cmd gt \
>        --bash <($out/bin/gt completion) \
> +      --fish <(GT_PAGER= $out/bin/gt fish) \

when I ran without that, the fish completion script is truncated with

```
WARNING: Tried to send output to your pager (less) but encountered an error.
You can change your configured pager or disable paging: gt user pager --help
ERROR: Command failed with error exit code 127:
less 
```
