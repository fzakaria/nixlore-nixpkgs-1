From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Mon, 16 Jun 2025 13:46:52 +0000
Message-ID: <409766.rc2150056223@nixpkgs.nixlore.dev>
In-Reply-To: <409766.patch.14986e657344@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev> <409766.patch.14986e657344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#discussion_r2150056223
X-GitHub-Login: fricklerhandwerk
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

This would evaluate twice here, which may waste l quite a lot of time. Why not run it once with `--out-link ${serve:?}` and pipe stderr to the error file directly?
