From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxygen-awesome-css: init at 2.3.4
Date: Tue, 13 May 2025 10:04:57 +0000
Message-ID: <406728.patch.cfc124aff71e@nixpkgs.nixlore.dev>
In-Reply-To: <406728@nixpkgs.nixlore.dev>
References: <406728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406728/commits/cfc124aff71e8330e2a0d9ec138df77023e6970c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Patka <69802930+patka-123@users.noreply.github.com>
---
 .../do/doxygen-awesome-css/package.nix        | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/do/doxygen-awesome-css/package.nix

diff --git a/pkgs/by-name/do/doxygen-awesome-css/package.nix b/pkgs/by-name/do/doxygen-awesome-css/package.nix
new file mode 100644
index 000000000000..05412686981a
--- /dev/null
+++ b/pkgs/by-name/do/doxygen-awesome-css/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "doxygen-awesome-css";
+  version = "2.3.4";
+
+  src = fetchFromGitHub {
+    owner = "jothepro";
+    repo = "doxygen-awesome-css";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-g4Smy7BJ//4wQigAnx5fJQe5QxoLc6Aopm8O7S2lVkY=";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/jothepro/doxygen-awesome-css/releases/tag/v${finalAttrs.version}";
+    description = "CSS theme for doxygen html-documentation with lots of customization parameters";
+    homepage = "https://github.com/jothepro/doxygen-awesome-css";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
