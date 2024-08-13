From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Tue, 13 Aug 2024 21:55:12 +0000
Message-ID: <332612.rc1715976932@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.1fc77a5ce2a6@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.1fc77a5ce2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1715976932
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -1,15 +1,32 @@
> [...]
> +
> +## `installShellCompletion` {#installshellfiles-installshellcompletion}
> +
> +The `installShellCompletion` function takes one or more paths to shell completion files.
> +
> +By default it will autodetect the shell type from the completion file extension, but you may also specify it by passing one of `--bash`, `--fish`, or `--zsh`. These flags apply to all paths listed after them (up until another shell flag is given). Each path may also have a custom installation name provided by providing a flag `--name NAME` before the path. If this flag is not provided, zsh completions will be renamed automatically such that `foobar.zsh` becomes `_foobar`. A root name may be provided for all paths using the flag `--cmd NAME`; this synthesizes the appropriate name depending on the shell (e.g. `--cmd foo` will synthesize the name `foo.bash` for bash and `_foo` for zsh).
> 
>  ```nix

Consider adding a section like 


```markdown
## Examples
```

As these examples are all "under" installShellCompletion with the new headings.

Alternatively, consider adding examples under each heading more specifically showing off the features of each stdenv function.
