From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gamut-cli: init at v0.9.0
Date: Sun, 08 Dec 2024 16:45:12 +0000
Message-ID: <363281.patch.d5431d11bc2e@nixpkgs.nixlore.dev>
In-Reply-To: <363281@nixpkgs.nixlore.dev>
References: <363281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363281/commits/d5431d11bc2ed83c17b3a91f1bffcfad9848f380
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
index 000000000000..5fe7b04a1764
--- /dev/null
+++ b/pkgs/by-name/ga/gamut-cli/package.nix
@@ -0,0 +1,34 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib
+}:
+{
+  pet = buildGoModule rec {
+    pname = "gamut-cli";
+    version = "0.9.0";
+
+    src = fetchFromGitHub {
+      owner = "nikolaizombie1";
+      repo = "gamut-cli";
+      rev = "v${version}";
+      hash = "sha256-ayBpx9GRE0pkVl8Zo9clsEoW+3Gwd7ynl5Ov1XO8q1I=";
+    };
+
+    vendorHash = "sha256-2KtQpzgz6xTupbejkm95OVxnamZmBwanPmzUkjzkB+o=";
+
+    meta = {
+      description = "A command line interface for the gamut library made by muesli.";
+      homepage = "https://github.com/nikolaizombie1/gamut-cli/tree/main";
+      license = lib.licenses.gpl3;
+      maintainers = [
+      {
+        name = "Fabio J. Matos Nieves";
+        email = "fabio.matos999@gmail.com";
+        githubId = "70602908";
+        github = "nikolaizombie1";
+      }
+    ];
+    };
+  };
+}
