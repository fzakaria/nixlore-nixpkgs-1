From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] satysfiPackages.zrbase: init at 0.4.0
Date: Fri, 10 Jan 2025 04:27:32 +0000
Message-ID: <372555.patch.c413d82c241a@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/c413d82c241a23e86bb6508fa5ed9220798512a4
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../satysfi-packages/zrbase/default.nix       | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/satysfi-packages/zrbase/default.nix

diff --git a/pkgs/development/satysfi-packages/zrbase/default.nix b/pkgs/development/satysfi-packages/zrbase/default.nix
new file mode 100644
index 000000000000..75a8990739c6
--- /dev/null
+++ b/pkgs/development/satysfi-packages/zrbase/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  satyrographosInstallHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "satysfi-zrbase";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "zr-tex8r";
+    repo = "satysfi-zrbase";
+    tag = finalAttrs.version;
+    hash = "sha256-waqV3IJEeFOoex0vqI8zPogc/t3nDF7gQalm3Gfu0cA=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  nativeBuildInputs = [ satyrographosInstallHook ];
+
+  meta = {
+    description = "A collection of packages to make programming in SATySFi more comfortable";
+    homepage = "https://github.com/zr-tex8r/satysfi-zrbase";
+    changelog = "https://github.com/zr-tex8r/satysfi-zrbase/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+})
