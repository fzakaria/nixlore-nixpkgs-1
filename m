From: "dzmitry-lahoda" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lsh: init at 1.3.3
Date: Wed, 08 Jan 2025 15:28:16 +0000
Message-ID: <372168.patch.610dadfba8b4@nixpkgs.nixlore.dev>
In-Reply-To: <372168@nixpkgs.nixlore.dev>
References: <372168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372168/commits/610dadfba8b42d8335d5b103e0a3325a4d53d270
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsh/package.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix      |  1 -
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ls/lsh/package.nix

diff --git a/pkgs/by-name/ls/lsh/package.nix b/pkgs/by-name/ls/lsh/package.nix
new file mode 100644
index 000000000000..bfa38767ab47
--- /dev/null
+++ b/pkgs/by-name/ls/lsh/package.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "lsh";
+  version = "1.3.3";
+  src = fetchFromGitHub {
+    owner = "latitudesh";
+    repo = "lsh";
+    rev = "v${version}";
+    sha256 = "0YpjG4u+wb4LRWzfTddKFwut0MBzEch+HZijmZiVXpE=";
+  };
+  vendorHash = "sha256-ogdyzfayleka4Y8x74ZtttD7MaeCl1qP/rQi9x0tMto=";
+  subPackages = [ "." ];
+  meta = with lib; {
+    changelog = "https://github.com/latitudesh/lsh/releases/tag/v${version}";
+    description = "Command-Line Interface for Latitude.sh";
+    homepage = "https://github.com/latitudesh/lsh";
+    license = licenses.mit;
+    maintainers = [ lib.maintainers.dzmitry-lahoda ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2775290c81ae..b70bfc0232ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -830,7 +830,6 @@ mapAliases {
   lobster-two = throw "'lobster-two' has been renamed to/replaced by 'google-fonts'"; # Converted to throw 2024-10-17
   loc = throw "'loc' has been removed due to lack of upstream maintenance. Consider 'tokei' as an alternative."; # Added 2025-01-25
   loop = throw "'loop' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
-  lsh = throw "lsh has been removed as it had no maintainer in Nixpkgs and hasn't seen an upstream release in over a decade"; # Added 2024-08-14
   luna-icons = throw "luna-icons has been removed as it was removed upstream"; # Added 2024-10-29
   lv_img_conv = throw "'lv_img_conv' has been removed from nixpkgs as it is broken"; # Added 2024-06-18
   lxd = lib.warnOnInstantiate "lxd has been renamed to lxd-lts" lxd-lts; # Added 2024-04-01
