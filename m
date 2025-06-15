From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.processor: init at 0.1
Date: Sun, 15 Jun 2025 02:34:58 +0000
Message-ID: <416848.patch.a7f2812611d5@nixpkgs.nixlore.dev>
In-Reply-To: <416848@nixpkgs.nixlore.dev>
References: <416848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416848/commits/a7f2812611d54150b5cbb2b7d0f25e2cab6e757d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ocaml-modules/processor/default.nix       | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/processor/default.nix

diff --git a/pkgs/development/ocaml-modules/processor/default.nix b/pkgs/development/ocaml-modules/processor/default.nix
new file mode 100644
index 000000000000..4a914449251a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/processor/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromGitHub,
+}:
+
+buildDunePackage rec {
+  pname = "processor";
+  version = "0.1";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchFromGitHub {
+    owner = "haesbaert";
+    repo = "ocaml-processor";
+    tag = "v${version}";
+    hash = "sha256-eGSNYjVbUIUMelajqZYOd3gvmRKQ9UP3TfMflLR9i7k=";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "CPU topology and affinity for ocaml-multicore";
+    homepage = "https://haesbaert.github.io/ocaml-processor/processor/index.html";
+    downloadPage = "https://github.com/haesbaert/ocaml-processor";
+    changelog = "https://github.com/haesbaert/ocaml-processor/releases/tag/v${version}";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 505a3b5200ef..d1a47ba78343 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1774,6 +1774,8 @@ let
 
         process = callPackage ../development/ocaml-modules/process { };
 
+        processor = callPackage ../development/ocaml-modules/processor { };
+
         prometheus = callPackage ../development/ocaml-modules/prometheus { };
 
         progress = callPackage ../development/ocaml-modules/progress { };
