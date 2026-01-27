From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: fix non-webdoc installs
Date: Tue, 27 Jan 2026 18:00:07 +0000
Message-ID: <378480.rc2733209943@nixpkgs.nixlore.dev>
In-Reply-To: <378480.patch.08e5c844405c@nixpkgs.nixlore.dev>
References: <378480@nixpkgs.nixlore.dev> <378480.patch.08e5c844405c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378480#discussion_r2733209943
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -201,6 +203,17 @@ stdenv.mkDerivation {
> [...]
> +    if [ -d "$DOC_INSTALLER_BUNDLE_DIR" ]; then
> +      # newer installer, bundles Documentation installer separately
> +      cd "$DOC_INSTALLER_BUNDLE_DIR"
> +      DOCTMP=$(mktemp -d -p "$TMPDIR")
> +      patchShebangs ./MathInstaller
> +      sed -i 's/`hostname`/""/' ./MathInstaller
> +      HOME="$TMPDIR/home" ./MathInstaller -targetdir="$DOCTMP" -auto -verbose
> +      rsync -a "$DOCTMP/Documentation/English" "$out/libexec/Mathematica/Documentation/"

Isn't `rsync` a bit of an overkill here? Wouldn't just a `mv` suffice?

Also, will it work when `lang` is not `en`?
