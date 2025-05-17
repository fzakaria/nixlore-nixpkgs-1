From: "JetHair" <jethair@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libansilove: init at 1.4.2
Date: Sat, 17 May 2025 21:48:08 +0000
Message-ID: <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
In-Reply-To: <408159@nixpkgs.nixlore.dev>
References: <408159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408159/commits/79927b4ec250465a7ad98692c79861eaba241935
X-GitHub-Login: JetHair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  2 +-
 pkgs/by-name/li/libansilove/package.nix | 35 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libansilove/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6c6a32c0e071..a9575f72bd37 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11482,7 +11482,7 @@
     githubId = 30251156;
     name = "Jesse Moore";
   };
-  jethair= {
+  jethair = {
     email = "jethair@duck.com";
     github = "JetHair";
     githubId = 106916147;
diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
new file mode 100644
index 000000000000..5343ed1b0b0c
--- /dev/null
+++ b/pkgs/by-name/li/libansilove/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libansilove";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "ansilove";
+    repo = "libansilove";
+    tag = version;
+    hash = "sha256-kbQ7tbQbJ8zYhdbfiVZY26woyR4NNzqjCJ/5nrunlWs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [ gd ];
+
+  meta = {
+    description = "Library for converting ANSI, ASCII, and other formats to PNG";
+    homepage = "https://github.com/ansilove/libansilove";
+    changelog = "https://github.com/ansilove/libansilove/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jethair ];
+    mainProgram = "libansilove";
+    platforms = lib.platforms.unix;
+  };
+}
