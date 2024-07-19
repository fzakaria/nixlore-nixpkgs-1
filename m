From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lomiri.lomiri-system-settings-security-privacy: Fix compatibility with newer libqofono
Date: Fri, 19 Jul 2024 17:05:38 +0000
Message-ID: <328481.patch.6ea3ec6fd642@nixpkgs.nixlore.dev>
In-Reply-To: <328481@nixpkgs.nixlore.dev>
References: <328481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328481/commits/6ea3ec6fd642c870369a5b6cfc27cf7be7d25a0b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/lomiri-system-settings-security-privacy.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-security-privacy.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-security-privacy.nix
index 29a10f12a829..093a5eb5cd21 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-security-privacy.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/plugins/lomiri-system-settings-security-privacy.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace CMakeLists.txt \
         --replace-fail "pkg_get_variable($pcvarname LomiriSystemSettings $pcvar)" "set($pcvarname $(pkg-config LomiriSystemSettings --define-variable=prefix=$out --define-variable=libdir=$out/lib --variable=$pcvar))"
     done
+
+    # Compatibility with newer libqofono
+    substituteInPlace plugins/security-privacy/{Ofono,PageComponent,SimPin}.qml \
+      --replace-fail 'import MeeGo.QOfono' 'import QOfono'
   '';
 
   strictDeps = true;
