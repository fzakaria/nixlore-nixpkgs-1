From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beetsPackages.audible: init at 1.0.0
Date: Sat, 07 Dec 2024 14:22:58 +0000
Message-ID: <362827.patch.e947089d443c@nixpkgs.nixlore.dev>
In-Reply-To: <362827@nixpkgs.nixlore.dev>
References: <362827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362827/commits/e947089d443c07ab6d4370677363dc924b05eda9
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix         |  1 +
 pkgs/tools/audio/beets/plugins/audible.nix | 45 ++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/audio/beets/plugins/audible.nix

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 85244c0e0b89..f588e95b1618 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -54,6 +54,7 @@ lib.makeExtensible (self: {
   };
 
   alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
+  audible = callPackage ./plugins/audible.nix { beets = self.beets-minimal; };
   copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
   extrafiles = callPackage ./plugins/extrafiles.nix { beets = self.beets-minimal; };
 })
diff --git a/pkgs/tools/audio/beets/plugins/audible.nix b/pkgs/tools/audio/beets/plugins/audible.nix
new file mode 100644
index 000000000000..8ff8d78e5d3d
--- /dev/null
+++ b/pkgs/tools/audio/beets/plugins/audible.nix
@@ -0,0 +1,45 @@
+{
+  beets,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "beets-audible";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Neurrone";
+    repo = "beets-audible";
+    rev = "v${version}";
+    hash = "sha256-m955KPtYfjmtm9kHhkZLWoMYzVq0THOwvKCJYiVna7k=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies =
+    [ beets ]
+    ++ (with python3Packages; [
+      markdownify
+      natsort
+      tldextract
+    ]);
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Beets-audible: Organize Your Audiobook Collection With Beets";
+    homepage = "https://github.com/Neurrone/beets-audible";
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ jwillikers ];
+  };
+}
