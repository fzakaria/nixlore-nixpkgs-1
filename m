From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-gra: init at 0.6.0
Date: Tue, 05 Nov 2024 11:23:06 +0000
Message-ID: <353801.patch.7f2f5914473d@nixpkgs.nixlore.dev>
In-Reply-To: <353801@nixpkgs.nixlore.dev>
References: <353801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353801/commits/7f2f5914473d48aa38762038fe2ae857d5a16028
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-gra/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-gra/package.nix

diff --git a/pkgs/by-name/ca/cargo-gra/package.nix b/pkgs/by-name/ca/cargo-gra/package.nix
new file mode 100644
index 000000000000..88e5646e5d61
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-gra/package.nix
@@ -0,0 +1,25 @@
+{
+  rustPlatform,
+  fetchCrate,
+  lib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-gra";
+  version = "0.6.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-cli7qaIVYvoZpDml/QAxm2vjvh/g28zlDSpU9IIUBfw=";
+  };
+
+  cargoHash = "sha256-xsaavcpDaiDDbL3Dl+7NLcfB5U6vuYsVPoIuA/KXCvI=";
+
+  meta = {
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://gitlab.com/floers/gtk-stuff/cargo-gra/";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = lib.platforms.unix;
+    description = "gtk-rust-app cli for building flatpak apps with ease";
+  };
+}
