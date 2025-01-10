From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] satysfiPackages.fss: init at 0.2.0
Date: Fri, 10 Jan 2025 04:27:36 +0000
Message-ID: <372555.patch.91335bcc7a3c@nixpkgs.nixlore.dev>
In-Reply-To: <372555@nixpkgs.nixlore.dev>
References: <372555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372555/commits/91335bcc7a3c85ba4f5e737b55b788cca27d749a
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../satysfi-packages/fss/default.nix          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/satysfi-packages/fss/default.nix

diff --git a/pkgs/development/satysfi-packages/fss/default.nix b/pkgs/development/satysfi-packages/fss/default.nix
new file mode 100644
index 000000000000..1bab2e0ab6d1
--- /dev/null
+++ b/pkgs/development/satysfi-packages/fss/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  satyrographosInstallHook,
+  satysfiPackages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "satysfi-fss";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "na4zagin3";
+    repo = "satysfi-fss";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9MLw4A5pF5f3KY5r7v+bDV9BAaPzKRh1Yi+dQi5QMPs=";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ satyrographosInstallHook ];
+
+  dependencies = with satysfiPackages; [
+    base
+  ];
+
+  meta = {
+    description = "Font Selection Scheme for SATySFi";
+    homepage = "https://github.com/na4zagin3/satysfi-fss";
+    changelog = "https://github.com/na4zagin3/satysfi-fss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+})
