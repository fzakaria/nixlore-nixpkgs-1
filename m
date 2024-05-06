From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPackages.committed: init at 1.0.20
Date: Mon, 06 May 2024 12:47:09 +0000
Message-ID: <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
In-Reply-To: <309555@nixpkgs.nixlore.dev>
References: <309555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309555/commits/89bf810b12c0f67beac099d17a45f8104d92ac31
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/co/committed/package.nix

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
new file mode 100644
index 000000000000..54801f42e692
--- /dev/null
+++ b/pkgs/by-name/co/committed/package.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, rustPlatform, }:
+rustPlatform.buildRustPackage rec {
+  pname = "committed";
+  version = "1.0.20";
+
+  src = fetchFromGitHub {
+    owner = "crate-ci";
+    repo = pname;
+    rev = "e0a4ba358ac0e6292e750f61b74f77a347eb10ad";
+    hash = "sha256-HqZYxV2YjnK7Q3A7B6yVFXME0oc3DZ4RfMkDGa2IQxA=";
+  };
+  cargoHash = "sha256-AmAEGVWq6KxLtiHDGIFVcoP1Wck8z+P9mnDy0SSSJNM=";
+
+  meta = {
+    homepage = "https://github.com/crate-ci/committed";
+    description = "Nitpicking commit history since beabf39";
+    mainProgram = "committed";
+    license = with lib.licenses; [ mit asl20 ];
+    maintainers = with lib.maintainers; [ nydragon ];
+    platforms = lib.platforms.linux;
+  };
+}
