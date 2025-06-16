From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Mon, 16 Jun 2025 16:28:47 +0000
Message-ID: <409766.rc2150411460@nixpkgs.nixlore.dev>
In-Reply-To: <409766.rc2150056223@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.rc2150056223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2150411460
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
> @@ -1,123 +1,122 @@
> [...]
> -        $serve/
> -    else
> -      set +x
> -      ${lib.getExe error-page} "$stderr" > $error_page_absolute
> -      set -x
> +      if [ $exit_status -eq 0 ];
> +      then
> +        out_link="$(nix-build --no-out-link ${buildArgs})"

I removed the second `nix-build`, by using `$staging`. This way I can `rm -rf` before setting the link.

Edit: otherwise I'd get something like this:

```ShellSession
$ cd $(mktemp -d)
$ mkdir -p a/b/c/d
$ nix build nixpkgs#hello -o a
error: cannot create symlink '/tmp/tmp.SSgl9uYona/a'; already exists
```
