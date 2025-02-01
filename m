From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: fix non-webdoc installs
Date: Sat, 01 Feb 2025 16:03:42 +0000
Message-ID: <378480.rc1938298521@nixpkgs.nixlore.dev>
In-Reply-To: <378480.patch.08e5c844405c@nixpkgs.nixlore.dev>
References: <378480@nixpkgs.nixlore.dev> <378480.patch.08e5c844405c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378480#discussion_r1938298521
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -201,6 +203,17 @@ stdenv.mkDerivation {
> [...]
> +    DOC_INSTALLER_BUNDLE_DIR="$TMPDIR/Unix/.bundle/Unix/Installer"
> +    if [ -d "$DOC_INSTALLER_BUNDLE_DIR" ]; then
> +      # newer installer, bundles Documentation installer separately
> +      cd "$DOC_INSTALLER_BUNDLE_DIR"
> +      DOCTMP=$(mktemp -d -p "$TMPDIR")
> +      patchShebangs ./MathInstaller
> +      sed -i 's/`hostname`/""/' ./MathInstaller
> +      HOME="$TMPDIR/home" ./MathInstaller -targetdir="$DOCTMP" -auto -verbose

Is it possible to install directly into `$out/libexec/Mathematica/Documentation/`, thus avoiding the temporary directory creation and the synchronization?
