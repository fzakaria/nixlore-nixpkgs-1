From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardpeek: fix darwin build
Date: Fri, 18 Apr 2025 15:37:20 +0000
Message-ID: <399602.rc2050784854@nixpkgs.nixlore.dev>
In-Reply-To: <399602.patch.25f57e1e8c64@nixpkgs.nixlore.dev>
References: <399602@nixpkgs.nixlore.dev> <399602.patch.25f57e1e8c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399602#discussion_r2050784854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cardpeek/default.nix b/pkgs/applications/misc/cardpeek/default.nix
> @@ -29,33 +28,30 @@ stdenv.mkDerivation {
>    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      # replace xcode check and hard-coded PCSC framework path
>      substituteInPlace configure.ac \
> -      --replace 'if test ! -e "/Applications/Xcode.app/"; then' 'if test yes != yes; then' \
> -      --replace 'PCSC_HEADERS=`ls -d /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/*.sdk/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers/ | sort | head -1`' 'PCSC_HEADERS=${PCSC}/Library/Frameworks/PCSC.framework/Headers'
> +      --replace-fail 'if test ! -e "/Applications/Xcode.app/"; then' 'if test yes != yes; then' \
> +      --replace-fail 'PCSC_HEADERS=`ls -d /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/*.sdk/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers/ | sort | head -1`' 'PCSC_HEADERS=$SDKROOT/System/Library/Frameworks/PCSC.framework/Versions/Current/Headers'

FWIW, framework headers are always available if you pass `-framework`. This is fine, but a better patch would be to drop the `PCSC_HEADERS` line and replace the `-I` with `-framework PCSC`. What it’s currently doing is not idiomatic for the macOS toolchain.
