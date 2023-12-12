From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beetsPackages.audible: init at 1.0.0
Date: Tue, 12 Dec 2023 19:08:50 +0000
Message-ID: <273809.patch.7801b4386a75@nixpkgs.nixlore.dev>
In-Reply-To: <273809@nixpkgs.nixlore.dev>
References: <273809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273809/commits/7801b4386a75105d85d31814d7f8cf0a249813f3
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix         |  1 +
 pkgs/tools/audio/beets/plugins/audible.nix | 46 ++++++++++++++++++++++
 2 files changed, 47 insertions(+)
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
index 000000000000..f2f3d4da96fc
--- /dev/null
+++ b/pkgs/tools/audio/beets/plugins/audible.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  beets,
+  beetsPackages,
+}:
+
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
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    beets
+    beetsPackages.copyartifacts
+    markdownify
+    natsort
+    tldextract
+  ];
+
+  pythonImportsCheck = [
+    "beetsplug.api"
+    "beetsplug.audible"
+    "beetsplug.book"
+    "beetsplug.goodreads"
+  ];
+
+  meta = {
+    description = "Beets plugin to manage audiobook collections";
+    homepage = "https://github.com/Neurrone/beets-audible";
+    changelog = "https://github.com/Neurrone/beets-audible/blob/v${version}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ dansbandit ];
+    license = lib.licenses.mit;
+    inherit (beets.meta) platforms;
+  };
+}
