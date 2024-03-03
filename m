From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] srgn: init at 0.10.2
Date: Sun, 03 Mar 2024 19:54:42 +0000
Message-ID: <293076.patch.5af05abc7c53@nixpkgs.nixlore.dev>
In-Reply-To: <293076@nixpkgs.nixlore.dev>
References: <293076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293076/commits/5af05abc7c53ef3642dab5d5c0104dde365bfd30
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srgn/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/sr/srgn/package.nix

diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
new file mode 100644
index 000000000000..d7eac8a39ecc
--- /dev/null
+++ b/pkgs/by-name/sr/srgn/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "srgn";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "alexpovel";
+    repo = "srgn";
+    rev = "srgn-v${version}";
+    hash = "sha256-szOknySy7P/ZYVCJceg4eQtOf3wshQR2zHWqhqcvpNA=";
+  };
+
+  cargoHash = "sha256-vGBe0yZP+FwGDY9JTV4rP6ESmPerzYg27g7+9SNDOAw=";
+
+  # currently, the tests try to run `git restore`, which fails.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A code surgeon for precise text and code transplantation.";
+    homepage = "https://github.com/NixOS/nixpkgs/issues/293066";
+    license = licenses.mit;
+    maintainers = with maintainers; [ binarycat ];
+    mainProgram = "srgn";
+  };
+}
