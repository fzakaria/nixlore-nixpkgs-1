From: "JetHair" <jethair@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ansilove: init at 4.2.1
Date: Sat, 17 May 2025 21:48:09 +0000
Message-ID: <408159.patch.93cf1a9a6249@nixpkgs.nixlore.dev>
In-Reply-To: <408159@nixpkgs.nixlore.dev>
References: <408159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408159/commits/93cf1a9a62497013c87792038290a67e3ccb3a34
X-GitHub-Login: JetHair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansilove/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/an/ansilove/package.nix

diff --git a/pkgs/by-name/an/ansilove/package.nix b/pkgs/by-name/an/ansilove/package.nix
new file mode 100644
index 000000000000..ea2faa9b5fd5
--- /dev/null
+++ b/pkgs/by-name/an/ansilove/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libansilove,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ansilove";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "ansilove";
+    repo = "ansilove";
+    tag = version;
+    hash = "sha256-13v2NLVJt11muwocBiQYz/rxQkte/W6LXwB/H/E9Nvk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [ libansilove ];
+
+  meta = {
+    description = "ANSI and ASCII art to PNG converter in C";
+    homepage = "https://github.com/ansilove/ansilove";
+    changelog = "https://github.com/ansilove/ansilove/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jethair ];
+    mainProgram = "ansilove";
+    platforms = lib.platforms.unix;
+  };
+}
