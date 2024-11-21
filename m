From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gamut-cli: init at v0.8.0
Date: Thu, 21 Nov 2024 00:39:10 +0000
Message-ID: <357727.patch.acee02fc0ed4@nixpkgs.nixlore.dev>
In-Reply-To: <357727@nixpkgs.nixlore.dev>
References: <357727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357727/commits/acee02fc0ed42fbbf37a16b64c9feff8964d57db
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamut-cli/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamut-cli/package.nix

diff --git a/pkgs/by-name/ga/gamut-cli/package.nix b/pkgs/by-name/ga/gamut-cli/package.nix
new file mode 100644
index 000000000000..cd48844a24b2
--- /dev/null
+++ b/pkgs/by-name/ga/gamut-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+{
+  pet = buildGoModule rec {
+    pname = "gamut-cli";
+    version = "0.8.0";
+
+    src = fetchFromGitHub {
+      owner = "nikolaizombie1";
+      repo = "gamut-cli";
+      rev = "v${version}";
+      hash = "sha256-KQ5qVJBP5gK1BNRd6ilqlBuwI8Il/lVENX2BP+qtZWg=";
+    };
+
+    vendorHash = "sha256-2KtQpzgz6xTupbejkm95OVxnamZmBwanPmzUkjzkB+o=";
+
+    meta = {
+      description = "A command line interface for the gamut library made by muesli.";
+      homepage = "https://github.com/nikolaizombie1/gamut-cli/tree/main";
+      license = lib.licenses.gpl3;
+      maintainers = [
+        {
+          name = "Fabio J. Matos Nieves";
+          email = "fabio.matos999@gmail.com";
+          githubId = "70602908";
+          github = "nikolaizombie1";
+        }
+      ];
+    };
+  };
+}
