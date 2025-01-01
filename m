From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pimsync: init at 0.1.0
Date: Wed, 01 Jan 2025 12:07:17 +0000
Message-ID: <369933.patch.e4e35bba8503@nixpkgs.nixlore.dev>
In-Reply-To: <369933@nixpkgs.nixlore.dev>
References: <369933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369933/commits/e4e35bba85036729d6a1a8b29081b6c28567da0b
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pimsync/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pi/pimsync/package.nix

diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
new file mode 100644
index 000000000000..16834e8a6c2b
--- /dev/null
+++ b/pkgs/by-name/pi/pimsync/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromSourcehut,
+  pkg-config,
+  sqlite,
+  scdoc,
+  makeWrapper,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pimsync";
+  version = "0.1.0";
+
+  src = fetchFromSourcehut {
+    owner = "~whynothugo";
+    repo = "pimsync";
+    rev = "v${version}";
+    hash = "sha256-upOCrpbveSSFrhdHDkTOmja4MLmsgtuoDHMsgXyulWI=";
+  };
+
+  cargoHash = "sha256-QRgyHzIjdI8+OzvM+3sfuxTNMVCdGxrMvQpCnot9iUM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    scdoc
+    makeWrapper
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  makeFlags = [
+    "build"
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = {
+    description = "Synchronise calendars and contacts";
+    homepage = "https://git.sr.ht/~whynothugo/pimsync";
+    license = lib.licenses.eupl12;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.qxrein ];
+    mainProgram = "pimsync";
+  };
+}
