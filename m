From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trojan-rs: init at 0.16.0-unstable-2024-11-21
Date: Tue, 12 Mar 2024 06:58:32 +0000
Message-ID: <295234.patch.ff9420be0064@nixpkgs.nixlore.dev>
In-Reply-To: <295234@nixpkgs.nixlore.dev>
References: <295234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295234/commits/ff9420be0064957d49e136720430fbd74f88b1f4
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: linsui <linsui555@gmail.com>
Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/tr/trojan-rs/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/tr/trojan-rs/package.nix

diff --git a/pkgs/by-name/tr/trojan-rs/package.nix b/pkgs/by-name/tr/trojan-rs/package.nix
new file mode 100644
index 000000000000..a748e7687aaa
--- /dev/null
+++ b/pkgs/by-name/tr/trojan-rs/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  lib,
+  ipset,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "trojan-rs";
+  version = "0.16.0-unstable-2024-11-21";
+
+  src = fetchFromGitHub {
+    owner = "lazytiger";
+    repo = "trojan-rs";
+    rev = "a996b83e3d57b571fa59f01034fcdd32a09ee8bc";
+    hash = "sha256-rtYvsFxxhkUuR/tLrRFvRBLG8C84Qs0kYmXkNP/Ai3c=";
+  };
+
+  cargoHash = "sha256-FJV4pMfaw4rHTYZekot5ZTBDChfS1gCPc5NqoLeGjws=";
+
+  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+  buildInputs = [ ipset ];
+
+  env.RUSTC_BOOTSTRAP = true;
+  env.RUSTFLAGS = "--cfg tokio_unstable";
+
+  meta = {
+    homepage = "https://github.com/lazytiger/trojan-rs";
+    description = "Trojan server and proxy programs written in Rust";
+    license = lib.licenses.mit;
+    mainProgram = "trojan";
+    maintainers = with lib.maintainers; [ oluceps ];
+  };
+}
