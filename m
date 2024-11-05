From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nrfconnect: drop
Date: Tue, 05 Nov 2024 18:08:45 +0000
Message-ID: <353880.patch.85ddff323064@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880/commits/85ddff3230648f6f842122c257068f5b8b271112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on `segger-jlink`.

This reverts commit c2f2509a7591da15d5159ca6b6d52efa950c0f88.
---
 pkgs/by-name/nr/nrfconnect/package.nix | 41 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/nr/nrfconnect/package.nix

diff --git a/pkgs/by-name/nr/nrfconnect/package.nix b/pkgs/by-name/nr/nrfconnect/package.nix
deleted file mode 100644
index a60ddd533441..000000000000
--- a/pkgs/by-name/nr/nrfconnect/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, fetchurl
-, appimageTools
-}:
-
-let
-  pname = "nrfconnect";
-  version = "4.4.1";
-
-  src = fetchurl {
-    url = "https://nsscprodmedia.blob.core.windows.net/prod/software-and-other-downloads/desktop-software/nrf-connect-for-desktop/${lib.versions.major version}-${lib.versions.minor version}-${lib.versions.patch version}/nrfconnect-${version}-x86_64.appimage";
-    hash = "sha256-x/vVSOEajuQtLATRXk8DVLlXHegCqP+acecaOFNeBb8=";
-    name = "${pname}-${version}.AppImage";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-
-in appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraPkgs = pkgs: [ pkgs.segger-jlink ];
-
-  extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/nrfconnect.desktop -t $out/share/applications
-    install -Dm444 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/nrfconnect.png \
-      -t $out/share/icons/hicolor/512x512/apps
-    substituteInPlace $out/share/applications/nrfconnect.desktop \
-      --replace 'Exec=AppRun' 'Exec=nrfconnect'
-  '';
-
-  meta = with lib; {
-    description = "Nordic Semiconductor nRF Connect for Desktop";
-    homepage = "https://www.nordicsemi.com/Products/Development-tools/nRF-Connect-for-desktop";
-    license = licenses.unfree;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ stargate01 ];
-    mainProgram = "nrfconnect";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 59f2dd213b9b..8636f8f48883 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -836,6 +836,7 @@ mapAliases {
   nix_2_3 = nixVersions.nix_2_3;
   nixfmt = lib.warn "nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style" nixfmt-classic; # Added 2024-03-31
   nrf-command-line-tools = throw "nrf-command-line-tools has been removed as it depends on segger-jlink, which was removed as it requires Qt 4, which has been end‐of‐life since 2015"; # Added 2024-11-05
+  nrfconnect = throw "nrfconnect has been removed as it depends on segger-jlink, which was removed as it requires Qt 4, which has been end‐of‐life since 2015"; # Added 2024-11-05
 
   # When the nixops_unstable alias is removed, nixops_unstable_minimal can be renamed to nixops_unstable.
 
