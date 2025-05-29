From: "Zachary Weiss" <20050953+zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsrcdump: init at 0-unstable-2023-12-30
Date: Thu, 29 May 2025 17:37:14 +0000
Message-ID: <412139.patch.e854601df586@nixpkgs.nixlore.dev>
In-Reply-To: <412139@nixpkgs.nixlore.dev>
References: <412139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412139/commits/e854601df586d414978305dcc621685bc1cdd874
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsrcdump/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsrcdump/package.nix

diff --git a/pkgs/by-name/rs/rsrcdump/package.nix b/pkgs/by-name/rs/rsrcdump/package.nix
new file mode 100644
index 000000000000..7f12c1b7f67b
--- /dev/null
+++ b/pkgs/by-name/rs/rsrcdump/package.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  python3Packages,
+  lib,
+}:
+python3Packages.buildPythonApplication {
+  pname = "rsrcdump";
+  version = "0-unstable-2023-12-30";
+
+  src = fetchFromGitHub {
+    owner = "jorio";
+    repo = "rsrcdump";
+    rev = "7426f3cb41e3cd237a01d6f2871f020bfbb6c9aa";
+    hash = "sha256-O1BfVIWhZMqNmBAVSqWPXmQ5FZ9Xchki23JGCAADggc=";
+  };
+
+  pyproject = true;
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  meta = {
+    description = "Extract and convert Mac resource forks";
+    homepage = "https://github.com/jorio/rsrcdump";
+    license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.all;
+    mainProgram = "rsrcdump";
+    maintainers = with lib.maintainers; [ zacharyweiss ];
+  };
+}
