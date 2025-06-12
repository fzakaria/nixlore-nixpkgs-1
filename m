From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.fishbang: init at 0-unstable-2025-01-10
Date: Thu, 12 Jun 2025 17:44:52 +0000
Message-ID: <416206.patch.d5a7aff28885@nixpkgs.nixlore.dev>
In-Reply-To: <416206@nixpkgs.nixlore.dev>
References: <416206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416206/commits/d5a7aff28885b1ec5f877013d5d9805708634faf
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix  |  2 ++
 pkgs/shells/fish/plugins/fishbang.nix | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/fishbang.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 6036ddb40aa5..22c9dc819e73 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -32,6 +32,8 @@ lib.makeScope newScope (
 
     fifc = callPackage ./fifc.nix { };
 
+    fishbang = callPackage ./fishbang.nix { };
+
     fish-bd = callPackage ./fish-bd.nix { };
 
     # Fishtape 2.x and 3.x aren't compatible,
diff --git a/pkgs/shells/fish/plugins/fishbang.nix b/pkgs/shells/fish/plugins/fishbang.nix
new file mode 100644
index 000000000000..0efced780dca
--- /dev/null
+++ b/pkgs/shells/fish/plugins/fishbang.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "fishbang";
+  version = "0-unstable-2025-01-10";
+
+  src = fetchFromGitHub {
+    owner = "BrewingWeasel";
+    repo = "fishbang";
+    rev = "f8d2721ac5508dbda54a666ebf12f1492c478277";
+    hash = "sha256-VHtjt3Xobvs0DTXJ1mFU8i84EEsNQv3yqbhjs7c1mNE=";
+  };
+
+  meta = {
+    description = "Bash bang commands for fish";
+    homepage = "https://github.com/BrewingWeasel/fishbang";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.marcel ];
+  };
+}
