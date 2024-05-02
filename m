From: "github@ArkieSoft" <wyatt@arkannon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloud-client-bin: init at 3.13.0
Date: Thu, 02 May 2024 03:49:42 +0000
Message-ID: <308426.patch.78d7178372df@nixpkgs.nixlore.dev>
In-Reply-To: <308426@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426/commits/78d7178372dfbd42ce21f1e4633bab3179c7b0e0
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../ne/nextcloud-client-bin/package.nix       | 44 +++++++++++++++++++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ne/nextcloud-client-bin/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b854584c8518..6e442bf52a15 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1635,6 +1635,12 @@
     githubId = 62168569;
     name = "arjix";
   };
+  ArkieSoft = {
+    email = "wyatt@arkannon.com";
+    github = "ArkieSoft";
+    name = "ArkieSoft";
+    githubId = 140302424;
+  };
   arkivm = {
     email = "vikram186@gmail.com";
     github = "arkivm";
diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
new file mode 100644
index 000000000000..3d2b237405d4
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
@@ -0,0 +1,44 @@
+{ p7zip
+, libarchive
+, stdenvNoCC
+, lib
+, fetchurl
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nextcloud-client-bin";
+  version = "3.13.0";
+
+  src = fetchurl {
+    url = "https://github.com/nextcloud-releases/desktop/releases/download/v${finalAttrs.version}/Nextcloud-${finalAttrs.version}.pkg";
+    hash = "sha256-xqrOJxkFCQcTN7N0ZEjT85zn+u/o/fJUMZdaMBizls0=";
+  };
+
+  unpackPhase = ''
+    7z x $src
+    bsdtar -xf Payload~
+  '';
+
+  nativeBuildInputs = [
+    p7zip
+    libarchive
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -R Applications/Nextcloud.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://nextcloud.com";
+    description = "Desktop Client for Nextcloud";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ ArkieSoft ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "nextcloud";
+  };
+})
