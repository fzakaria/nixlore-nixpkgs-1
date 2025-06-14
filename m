From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin: alias to librewolf
Date: Sat, 14 Jun 2025 14:51:58 +0000
Message-ID: <416711.patch.5e8d38067870@nixpkgs.nixlore.dev>
In-Reply-To: <416711@nixpkgs.nixlore.dev>
References: <416711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416711/commits/5e8d380678704a1cae101116356a17b06a62de0a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`librewolf` has more nixpkgs maintainers working on it.
This change follows up on the discussion started in
https://github.com/NixOS/nixpkgs/pull/412093#issuecomment-2929203830

Flagging the change as security related because `librewolf-bin` did
not receive the latest security fixes.

I preferred to alias it for now to make the transition as smooth as
possible on the stable branches.
---
 .../li/librewolf-bin-unwrapped/package.nix    | 117 ------------------
 .../li/librewolf-bin-unwrapped/update.sh      |  24 ----
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |  10 --
 4 files changed, 2 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
 delete mode 100755 pkgs/by-name/li/librewolf-bin-unwrapped/update.sh

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
deleted file mode 100644
index fd1e5e3268de..000000000000
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  config,
-  wrapGAppsHook3,
-  autoPatchelfHook,
-  alsa-lib,
-  curl,
-  dbus-glib,
-  gtk3,
-  libXtst,
-  libva,
-  pciutils,
-  pipewire,
-  adwaita-icon-theme,
-  writeText,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
-}:
-
-let
-  binaryName = "librewolf";
-
-  mozillaPlatforms = {
-    i686-linux = "linux-i686";
-    x86_64-linux = "linux-x86_64";
-    aarch64-linux = "linux-arm64";
-  };
-
-  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
-
-  arch = mozillaPlatforms.${stdenv.hostPlatform.system} or throwSystem;
-
-  policies = config.librewolf.policies or { };
-
-  policiesJson = writeText "librewolf-policies.json" (builtins.toJSON { inherit policies; });
-
-  pname = "librewolf-bin-unwrapped";
-
-  version = "139.0-1";
-in
-
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchurl {
-    url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
-    hash =
-      {
-        i686-linux = "sha256-nWJRYEmjX8aE9zSuLU1FMg4FeZuDiC1eu+nxIRPhlNE=";
-        x86_64-linux = "sha256-2PmN18Rda0KeguQRsd5sZr3TRS8cEkTY21WhxxahCFc=";
-        aarch64-linux = "sha256-EzgGhIrS/D6IEylrhX0uvpSkWte/mHMyUYjXsm0PUn8=";
-      }
-      .${stdenv.hostPlatform.system} or throwSystem;
-  };
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    autoPatchelfHook
-    patchelfUnstable
-  ];
-
-  buildInputs = [
-    gtk3
-    adwaita-icon-theme
-    alsa-lib
-    dbus-glib
-    libXtst
-  ];
-
-  runtimeDependencies = [
-    curl
-    libva.out
-    pciutils
-  ];
-
-  appendRunpaths = [ "${pipewire}/lib" ];
-
-  # Firefox uses "relrhack" to manually process relocations from a fixed offset
-  patchelfFlags = [ "--no-clobber-old-sections" ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $prefix/lib $out/bin
-    cp -r . $prefix/lib/librewolf-bin-${version}
-    ln -s $prefix/lib/librewolf-bin-${version}/librewolf $out/bin/${binaryName}
-    # See: https://github.com/mozilla/policy-templates/blob/master/README.md
-    mv $out/lib/librewolf-bin-${version}/distribution/policies.json $out/lib/librewolf-bin-${version}/distribution/extra-policies.json
-    ${lib.optionalString (config.librewolf.policies or false) ''
-      ln -s ${policiesJson} $out/lib/librewolf-bin-${version}/distribution/policies.json
-    ''}
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit binaryName;
-    applicationName = "LibreWolf";
-    libName = "librewolf-bin-${version}";
-    ffmpegSupport = true;
-    gssSupport = true;
-    gtk3 = gtk3;
-    updateScript = ./update.sh;
-  };
-
-  meta = {
-    description = "Fork of Firefox, focused on privacy, security and freedom (upstream binary release)";
-    homepage = "https://librewolf.net";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ dwrege ];
-    platforms = builtins.attrNames mozillaPlatforms;
-    mainProgram = "librewolf";
-    hydraPlatforms = [ ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh b/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh
deleted file mode 100755
index beeee3124a37..000000000000
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/update.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix curl coreutils jq common-updater-scripts
-
-set -eou pipefail
-
-latestVersion=$(curl ${GITLAB_TOKEN:+-H "Private-Token: $GITLAB_TOKEN"} -sL https://gitlab.com/api/v4/projects/44042130/releases | jq -r '.[0].tag_name')
-currentVersion=$(nix-instantiate --eval -E "with import ./. {}; librewolf-bin-unwrapped.version or (lib.getVersion librewolf-bin-unwrapped)" | tr -d '"')
-
-echo "latest  version: $latestVersion"
-echo "current version: $currentVersion"
-
-if [[ "$latestVersion" == "$currentVersion" ]]; then
-    echo "package is up-to-date"
-    exit 0
-fi
-
-for i in \
-    "i686-linux linux-i686" \
-    "x86_64-linux linux-x86_64" \
-    "aarch64-linux linux-arm64"; do
-    set -- $i
-    hash=$(nix hash convert --to sri --hash-algo sha256 $(curl ${GITLAB_TOKEN:+-H "Private-Token: $GITLAB_TOKEN"} -sL https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/$latestVersion/librewolf-$latestVersion-$2-package.tar.xz.sha256sum))
-    update-source-version librewolf-bin-unwrapped $latestVersion $hash --system=$1 --ignore-same-version
-done
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 68fae195ee44..2a21bd6ff830 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1046,6 +1046,8 @@ mapAliases {
   libreddit = throw "'libreddit' has been removed because it is unmaintained upstream. Consider using 'redlib', a maintained fork"; # Added 2024-07-17
   librtlsdr = rtl-sdr; # Added 2023-02-18
   librewolf-wayland = librewolf; # Added 2022-11-15
+  librewolf-bin = librewolf; # Added 2025-06-14
+  librewolf-bin-unwrapped = librewolf-unwrapped; # Added 2025-06-14
   libseat = throw "'libseat' has been renamed to/replaced by 'seatd'"; # Converted to throw 2024-10-17
   libsForQt515 = libsForQt5; # Added 2022-11-24
   libsoup = lib.warnOnInstantiate "‘libsoup’ has been renamed to ‘libsoup_2_4’" libsoup_2_4; # Added 2024-12-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7e155283026..d890a0b4fdec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12478,16 +12478,6 @@ with pkgs;
     libName = "librewolf";
   };
 
-  librewolf-bin = wrapFirefox librewolf-bin-unwrapped {
-    pname = "librewolf-bin";
-    extraPrefsFiles = [
-      "${librewolf-bin-unwrapped}/lib/librewolf-bin-${librewolf-bin-unwrapped.version}/librewolf.cfg"
-    ];
-    extraPoliciesFiles = [
-      "${librewolf-bin-unwrapped}/lib/librewolf-bin-${librewolf-bin-unwrapped.version}/distribution/extra-policies.json"
-    ];
-  };
-
   firefox_decrypt = python3Packages.callPackage ../tools/security/firefox_decrypt { };
 
   floorp-unwrapped = import ../applications/networking/browsers/floorp {
