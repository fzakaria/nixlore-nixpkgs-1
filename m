From: "Jente Hidskes Ankarberg" <dev@hjdskes.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-desktop: package for Darwin
Date: Thu, 11 Apr 2024 17:57:17 +0000
Message-ID: <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
In-Reply-To: <303417@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417/commits/64e192d0ea23d21250f97082fc879dca68d1e53c
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/darwin.nix  | 35 +++++++++++++++++++
 pkgs/by-name/bi/bitwarden-desktop/package.nix |  7 ++--
 2 files changed, 40 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bi/bitwarden-desktop/darwin.nix

diff --git a/pkgs/by-name/bi/bitwarden-desktop/darwin.nix b/pkgs/by-name/bi/bitwarden-desktop/darwin.nix
new file mode 100644
index 000000000000..930ef6289d13
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-desktop/darwin.nix
@@ -0,0 +1,35 @@
+{
+  pname,
+  meta,
+  fetchurl,
+  undmg,
+  stdenv,
+  ...
+}:
+
+let
+  version = "2024.3.2";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = (
+    fetchurl {
+      url = "https://github.com/bitwarden/clients/releases/download/desktop-v${version}/Bitwarden-${version}-universal.dmg";
+      sha256 = "sha256-SqChHwaOR4mJXeQPXsJqFpPDrAhdEjrBpT8PQaTK6B8=";
+    }
+  );
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r *.app $out/Applications
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 11a92d402c11..e5ce6a3d381d 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -14,8 +14,11 @@ let
     homepage = "https://bitwarden.com";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ amarshall kiwi ];
-    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; if stdenv.isDarwin then [ binaryNativeCode ] else [ fromSource ];
+    platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ];
     mainProgram = "bitwarden";
   };
-in
+in if stdenv.isDarwin then
+  callPackage ./darwin.nix (extraArgs // { inherit pname meta; })
+else
   callPackage ./linux.nix (extraArgs // { inherit pname meta; })
