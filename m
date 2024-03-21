From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] saunafs: init at 4.0.1
Date: Thu, 21 Mar 2024 19:58:02 +0000
Message-ID: <297811.patch.535b385f9486@nixpkgs.nixlore.dev>
In-Reply-To: <297811@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811/commits/535b385f9486436b3f73e90c46552405cc45ab3f
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saunafs/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sa/saunafs/package.nix

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
new file mode 100644
index 000000000000..726fd7754105
--- /dev/null
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "saunafs";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    owner = "leil-io";
+    repo = "saunafs";
+    rev = "v${version}";
+    hash = "sha256-R9a0AfG/SS95TQVB34fst05cZpmqupWW/XN+1ehbTf8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "A distributed POSIX file system";
+    homepage = "https://github.com/leil-io/saunafs";
+    changelog = "https://github.com/leil-io/saunafs/blob/${src.rev}/NEWS";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ _0x4A6F ];
+    mainProgram = "saunafs";
+    platforms = platforms.all;
+  };
+}
