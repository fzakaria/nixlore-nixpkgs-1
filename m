From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] trayscale: migrate to by-name
Date: Tue, 22 Oct 2024 00:12:23 +0000
Message-ID: <350376.patch.3efd949b2626@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/3efd949b2626bb9b83341dfceb3fd74cfe4a6bdd
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/trayscale/default.nix          | 57 -------------------
 pkgs/by-name/tr/trayscale/package.nix         | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/networking/trayscale/default.nix
 create mode 100644 pkgs/by-name/tr/trayscale/package.nix

diff --git a/pkgs/applications/networking/trayscale/default.nix b/pkgs/applications/networking/trayscale/default.nix
deleted file mode 100644
index 9fa5c40e073f..000000000000
--- a/pkgs/applications/networking/trayscale/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, pkg-config
-, wrapGAppsHook4
-, tailscale
-, gtk4
-, gobject-introspection
-, libadwaita
-}:
-
-buildGoModule rec {
-  pname = "trayscale";
-  version = "0.13.5";
-
-  src = fetchFromGitHub {
-    owner = "DeedleFake";
-    repo = "trayscale";
-    rev = "v${version}";
-    hash = "sha256-SBt9bK2fjxIEANjw+Gs+lHiWplzNMfporj+ZVtt50pw=";
-  };
-
-  vendorHash = "sha256-PPKrtvW0fwzCO+OqJ7S/Kd6WOwN1DqQDhpeQUPCSpUU=";
-
-  subPackages = [ "cmd/trayscale" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=deedles.dev/trayscale/internal/version.version=${version}"
-  ];
-
-  nativeBuildInputs = [ pkg-config gobject-introspection wrapGAppsHook4 ];
-  buildInputs = [ gtk4 libadwaita ];
-
-  # there are no actual tests, and it takes 20 minutes to rebuild
-  doCheck = false;
-
-  postInstall = ''
-    sh ./dist.sh install $out
-    glib-compile-schemas $out/share/glib-2.0/schemas
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : "${tailscale}/bin")
-  '';
-
-  meta = {
-    changelog = "https://github.com/DeedleFake/trayscale/releases/tag/${src.rev}";
-    description = "Unofficial GUI wrapper around the Tailscale CLI client";
-    homepage = "https://github.com/DeedleFake/trayscale";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sikmir ];
-    mainProgram = "trayscale";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/tr/trayscale/package.nix b/pkgs/by-name/tr/trayscale/package.nix
new file mode 100644
index 000000000000..9fa5c40e073f
--- /dev/null
+++ b/pkgs/by-name/tr/trayscale/package.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, pkg-config
+, wrapGAppsHook4
+, tailscale
+, gtk4
+, gobject-introspection
+, libadwaita
+}:
+
+buildGoModule rec {
+  pname = "trayscale";
+  version = "0.13.5";
+
+  src = fetchFromGitHub {
+    owner = "DeedleFake";
+    repo = "trayscale";
+    rev = "v${version}";
+    hash = "sha256-SBt9bK2fjxIEANjw+Gs+lHiWplzNMfporj+ZVtt50pw=";
+  };
+
+  vendorHash = "sha256-PPKrtvW0fwzCO+OqJ7S/Kd6WOwN1DqQDhpeQUPCSpUU=";
+
+  subPackages = [ "cmd/trayscale" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=deedles.dev/trayscale/internal/version.version=${version}"
+  ];
+
+  nativeBuildInputs = [ pkg-config gobject-introspection wrapGAppsHook4 ];
+  buildInputs = [ gtk4 libadwaita ];
+
+  # there are no actual tests, and it takes 20 minutes to rebuild
+  doCheck = false;
+
+  postInstall = ''
+    sh ./dist.sh install $out
+    glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : "${tailscale}/bin")
+  '';
+
+  meta = {
+    changelog = "https://github.com/DeedleFake/trayscale/releases/tag/${src.rev}";
+    description = "Unofficial GUI wrapper around the Tailscale CLI client";
+    homepage = "https://github.com/DeedleFake/trayscale";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+    mainProgram = "trayscale";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 148d19a13f3d..0e8b648e0ed6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12901,8 +12901,6 @@ with pkgs;
 
   tran = callPackage ../tools/networking/tran { };
 
-  trayscale = callPackage ../applications/networking/trayscale { };
-
   tpmmanager = libsForQt5.callPackage ../applications/misc/tpmmanager { };
 
   tpm-quote-tools = callPackage ../tools/security/tpm-quote-tools { };
