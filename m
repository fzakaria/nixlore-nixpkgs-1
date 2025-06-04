From: "s0me1newithhand7s" <litvinovb0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpc: init at 3.0.0
Date: Wed, 04 Jun 2025 21:12:35 +0000
Message-ID: <414056.patch.b3144dd06198@nixpkgs.nixlore.dev>
In-Reply-To: <414056@nixpkgs.nixlore.dev>
References: <414056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414056/commits/b3144dd06198790e7b16ea426216127dc6184f41
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpc/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpc/package.nix

diff --git a/pkgs/by-name/cp/cpc/package.nix b/pkgs/by-name/cp/cpc/package.nix
new file mode 100644
index 000000000000..2c3ab8378cc3
--- /dev/null
+++ b/pkgs/by-name/cp/cpc/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cpc";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "probablykasper";
+    repo = "cpc";
+    tag = "v${version}";
+    hash = "sha256-DjJIXV5rJxQOiMH8/0yZQBvDh+jbejzADt4WSGyhozI=";
+  };
+
+  cargoHash = "sha256-2k+aFrP/PQmlGr3gIF1queDjuo/+3KtnrOrx1+wrqEg=";
+
+  meta = {
+    mainProgram = "cpc";
+    description = "Text calculator with support for units and conversion";
+    homepage = "https://github.com/probablykasper/cpc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      s0me1newithhand7s
+    ];
+  };
+}
