From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alioth: init at 0.5.0
Date: Thu, 05 Sep 2024 12:09:37 +0000
Message-ID: <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
In-Reply-To: <339782@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782/commits/9a37f1e2a327c7ae7f4836a12a113905f1177c80
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alioth/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/al/alioth/package.nix

diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
new file mode 100644
index 000000000000..02bb4f39924a
--- /dev/null
+++ b/pkgs/by-name/al/alioth/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "alioth";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "alioth";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-K0Hx6EJYyPJZA+FLIj44BtUuZZOqWW2DUJt1QbeZyu0=";
+  };
+
+  # Checks use `debug_assert_eq!`
+  checkType = "debug";
+
+  cargoHash = "sha256-J+1SXHQJJxT0qN/ELAvwQFnKCo13ZrQClpbfleM4PkA=";
+
+  separateDebugInfo = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/google/alioth";
+    description = "Experimental Type-2 Hypervisor in Rust implemented from scratch";
+    license = licenses.asl20;
+    mainProgram = "alioth";
+    maintainers = with maintainers; [ astro ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+}
