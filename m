From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: fix non-webdoc installs
Date: Sat, 15 Feb 2025 18:38:57 +0000
Message-ID: <378480.rc1957171980@nixpkgs.nixlore.dev>
In-Reply-To: <378480.rc1938298521@nixpkgs.nixlore.dev>
References: <378480@nixpkgs.nixlore.dev> <378480.rc1938298521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378480#discussion_r1957171980
X-GitHub-Login: justinkb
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

I will investigate. I saw this technique used elsewhere in packaging mathematica, so I figured there was probably a good reason. (Maybe to reduce maintenance burden to avoid specifying specific paths for different versions) But still there is probably a simpler way to do it that works across versions. I think installing directly into the already existing mathematica documentation directory won't work, but we can probably move them without using rsync.
