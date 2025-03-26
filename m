From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Update_code-cursor_to_version_0.47.9,_including?= =?utf-8?q?_new_download_URLs_and=E2=80=A6?=
Date: Wed, 26 Mar 2025 19:43:06 +0000
Message-ID: <393308.rc2014896956@nixpkgs.nixlore.dev>
In-Reply-To: <393308.patch.e8869689518d@nixpkgs.nixlore.dev>
References: <393308@nixpkgs.nixlore.dev> <393308.patch.e8869689518d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393308#discussion_r2014896956
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -103,36 +103,23 @@ stdenvNoCC.mkDerivation {
> [...]
> -          darwinStem="$(echo "$darwinFilename" | sed -E s/^\(.+Build[^-]+\)-.+dmg$/\\1/)"
> -
> -          for platform in  "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"; do
> +      if [[ "$version" != "$currentVersion" ]]; then
> +          for platform in "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"; do
>                if [ $platform = "x86_64-linux" ]; then
> -                  url="$baseUrl/$linuxStem-x86_64.AppImage"
> +                  url="$baseUrl/linux/x64/Cursor-$version-x86_64.AppImage"

They've changed the AppImage names with their new build system.
