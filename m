From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Mon, 16 Jun 2025 16:10:17 +0000
Message-ID: <409766.rc2150377964@nixpkgs.nixlore.dev>
In-Reply-To: <409766.rc2150056223@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.rc2150056223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2150377964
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

> and pipe stderr to the error file directly

Can't do that, since the error file may be immutable:
- Before build \- error file is mutable
- First build succeeds \- error file is gone
- Second build fails \- error file is gone, but the directory in which the error file should be written is immutable

But yeah after a `rm -rf ${serve:?}` the error file can be written. But this should go after the `nix-build` invocation, as otherwise you'll get a `no such file or directory` again...
