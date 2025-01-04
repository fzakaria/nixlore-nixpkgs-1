From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srec2bin: init at 1.51
Date: Sat, 04 Jan 2025 11:52:18 +0000
Message-ID: <370834.patch.62bcaff544db@nixpkgs.nixlore.dev>
In-Reply-To: <370834@nixpkgs.nixlore.dev>
References: <370834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370834/commits/62bcaff544dbfc481229b24820db0f2f9c00d367
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srec2bin/package.nix   | 28 +++++++++++++++++++++++
 pkgs/by-name/sr/srec2bin/package.patch | 31 ++++++++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/sr/srec2bin/package.nix
 create mode 100644 pkgs/by-name/sr/srec2bin/package.patch

diff --git a/pkgs/by-name/sr/srec2bin/package.nix b/pkgs/by-name/sr/srec2bin/package.nix
new file mode 100644
index 000000000000..811399ea5e92
--- /dev/null
+++ b/pkgs/by-name/sr/srec2bin/package.nix
@@ -0,0 +1,28 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "srec2bin";
+  version = "1.51";
+
+  src = fetchFromGitHub {
+    owner = "srec2bin";
+    repo = "srec";
+    tag = "V${finalAttrs.version}";
+    hash = "sha256-akExYUp59Y0XA/MWif+/agz7DcsY/8Y6UI7jt/qMdwk=";
+  };
+
+  patches = [ ./package.patch ]; # upstream builds for windows
+
+  meta = {
+    description = "Tool for converting Motorola S-Record file into a binary image";
+    homepage = "https://github.com/srec2bin/srec";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ KSJ2000 ];
+    mainProgram = "srec2bin";
+  };
+})
diff --git a/pkgs/by-name/sr/srec2bin/package.patch b/pkgs/by-name/sr/srec2bin/package.patch
new file mode 100644
index 000000000000..5413ade75d2c
--- /dev/null
+++ b/pkgs/by-name/sr/srec2bin/package.patch
@@ -0,0 +1,31 @@
+diff --git a/Makefile b/Makefile
+index 56bbd49..23164ce 100644
+--- a/Makefile
++++ b/Makefile
+@@ -4,12 +4,12 @@ CFLAGS = -c -Wall -O2 -MMD
+ LDFLAGS = -fno-exceptions -s
+ 
+ MAKEFLAGS += -s
+-
+-ifeq ($(OS), Windows_NT)
+-	CC = mingw32-gcc
+-	EXE_SUFFIX = .exe
+-else
++UNAME := $(shell uname -s)
++EXE_SUFFIX = ""
++ifeq ($(UNAME), Linux)
+ 	CC = gcc
++else ifeq ($(UNAME), Darwin)
++	CC = clang
+ endif
+ 
+ LD = $(CC)
+@@ -59,4 +59,6 @@ clean:
+ 	-$(RM) $(RULES)
+ 	-$(RM) $(BIN2SREC_EXE) $(SREC2BIN_EXE) $(BINSPLIT_EXE)
+ 
+--include $(RULES)
+\ No newline at end of file
++-include $(RULES)
++install:
++	install -Dm755 $(BIN2SREC_EXE) $(SREC2BIN_EXE) $(BINSPLIT_EXE) -t $(out)/bin
