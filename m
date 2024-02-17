From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellCompletion: add sanity check
Date: Sat, 17 Feb 2024 16:41:09 +0000
Message-ID: <289517.rc1493367039@nixpkgs.nixlore.dev>
In-Reply-To: <289517.patch.6b6073f1fb70@nixpkgs.nixlore.dev>
References: <289517@nixpkgs.nixlore.dev> <289517.patch.6b6073f1fb70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289517#discussion_r1493367039
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/install-shell-files.sh b/pkgs/build-support/setup-hooks/install-shell-files.sh
> @@ -219,6 +219,11 @@ installShellCompletion() {
>          else
>              install -Dm644 -T "$arg" "$outPath"
>          fi || return
> +
> +        if [ $(stat -c %s "$outPath") -eq 0 ]; then

if this is checks the size, bash has a builtins for that:
```
       -s file
              True if file exists and has a size greater than zero.
```
