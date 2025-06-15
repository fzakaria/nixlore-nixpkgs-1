From: "Felix Salcher" <dev.felix.salcher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] add sessionizer package
Date: Sun, 15 Jun 2025 15:42:11 +0000
Message-ID: <417003.patch.b1217fc569ff@nixpkgs.nixlore.dev>
In-Reply-To: <417003@nixpkgs.nixlore.dev>
References: <417003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417003/commits/b1217fc569ff4d26a761ac8d94c0900a9cdd61be
X-GitHub-Login: salfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessionizer/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/se/sessionizer/package.nix

diff --git a/pkgs/by-name/se/sessionizer/package.nix b/pkgs/by-name/se/sessionizer/package.nix
new file mode 100644
index 000000000000..19f53aacc68e
--- /dev/null
+++ b/pkgs/by-name/se/sessionizer/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  pkgs,
+  buildGoModule,
+}:
+buildGoModule {
+  pname = "sessionizer";
+  version = "0.1.4";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "salfel";
+    repo = "sessionizer";
+    rev = "v0.1.4";
+    sha256 = "sha256-JZaJPxUEkUcNKB5EvoBuoMpiSZuB+q3hyl+tYjcI/ag=";
+  };
+
+  goPackagePath = "github.com/salfel/sessionizer";
+
+  vendorHash = "sha256-04uCddd3+5YlAATkrNciHaem9lX/2P8AHDfRDH0ut7c=";
+
+  proxyVendor = true;
+
+  buildInputs = [pkgs.fzf];
+
+  meta = with lib; {
+    description = "Session manager for tmux";
+    homepage = "https://github.com/salfel/sessionizer";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [salfel];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
