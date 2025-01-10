From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] satysfiPackages.base: init at 1.6.0
Date: Fri, 10 Jan 2025 04:27:35 +0000
Message-ID: <372555.patch.df2b316e8b0a@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/df2b316e8b0a02100400fbfde8eda1a9a1d20729
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../satysfi-packages/base/default.nix         | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/satysfi-packages/base/default.nix

diff --git a/pkgs/development/satysfi-packages/base/default.nix b/pkgs/development/satysfi-packages/base/default.nix
new file mode 100644
index 000000000000..51fbbd755265
--- /dev/null
+++ b/pkgs/development/satysfi-packages/base/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  satyrographosInstallHook,
+  satysfiPackages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "satysfi-base";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "nyuichi";
+    repo = "satysfi-base";
+    tag = finalAttrs.version;
+    hash = "sha256-bgWgGmuSHj/rlmNOtMX6o8E7RShvwnkK4hbqjChWF1U=";
+  };
+
+  dontBuild = true;
+  dontUnpack = true;
+
+  nativeBuildInputs = [ satyrographosInstallHook ];
+
+  dependencies = with satysfiPackages; [
+    fonts-dejavu
+    test
+  ];
+
+  meta = {
+    description = "Complementary collection of useful functions and modules for SATySFi";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+})
