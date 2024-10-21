From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] liblsl: init at 1.16.2
Date: Mon, 21 Oct 2024 16:55:38 +0000
Message-ID: <350286.patch.5ba0dd20427a@nixpkgs.nixlore.dev>
In-Reply-To: <350286@nixpkgs.nixlore.dev>
References: <350286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350286/commits/5ba0dd20427a4dfd6264362f13ec5bce75fe67f5
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/li/liblsl/package.nix

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
new file mode 100644
index 000000000000..36519bd2b40f
--- /dev/null
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -0,0 +1,32 @@
+{
+  cmake,
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liblsl";
+  version = "1.16.2";
+
+  src = fetchFromGitHub {
+    owner = "sccn";
+    repo = "liblsl";
+    rev = "v${version}";
+    sha256 = "sha256-nmu7Kxk4U5sGO8Od9JR4id4V4mjeibj4AHjUYhpGPeo=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [ "-DLSL_UNIXFOLDERS=ON" ];
+
+  meta = {
+    description = "C++ lsl library for multi-modal time-synched data transmission over the local network";
+    homepage = "https://github.com/sccn/liblsl";
+    changelog = "https://github.com/sccn/liblsl/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ abcsds ];
+    mainProgram = "liblsl";
+    platforms = lib.platforms.all;
+  };
+}
