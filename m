From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/php/builders/v2: copy installer-paths to the output
Date: Mon, 10 Feb 2025 20:39:26 +0000
Message-ID: <375311.rc1949848481@nixpkgs.nixlore.dev>
In-Reply-To: <375311.rc1941793711@nixpkgs.nixlore.dev>
References: <375311@nixpkgs.nixlore.dev> <375311.rc1941793711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375311#discussion_r1949848481
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
> @@ -96,9 +96,23 @@ composerVendorInstallHook() {
> [...]
> +        installer_path="${installer_path/\{\$name\}*/}";
> +        out_installer_path="$out/${installer_path/\{\$name\}*/}";
> +        # Copy the installer path if it exists
> +        if [[ -d "$installer_path" ]]; then
> +            mkdir -p $(dirname "$out_installer_path")
> +            cp -ar "$installer_path" "$out_installer_path"
> +            # Strip out the git repositories
> +            find $out_installer_path -name .git -type d -prune -print -exec rm -rf {} ";"

It's a preference but it doesn't guarantee all .git directories get removed if someone builds a project from for example private repositories. I don't think it's a bad thing to have.
