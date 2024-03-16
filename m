From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chess-tui: init at 1.2.0
Date: Sat, 16 Mar 2024 00:34:09 +0000
Message-ID: <296287.patch.c6ec86e62ca2@nixpkgs.nixlore.dev>
In-Reply-To: <296287@nixpkgs.nixlore.dev>
References: <296287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296287/commits/c6ec86e62ca23b4093de807d6e5b6c61a27dcd02
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  7 +++++++
 pkgs/tools/misc/chess-tui/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/misc/chess-tui/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 53ae8880787d..17681638d57e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2948,6 +2948,13 @@
     githubId = 8891115;
     name = "Brian Choy";
   };
+  ByteSudoer = {
+    email = "ByteSudoer@gmail.com";
+    github = "ByteSudoer";
+    githubId = 88513682;
+    name = "ByteSudoer";
+
+  };
   bzizou = {
     email = "Bruno@bzizou.net";
     github = "bzizou";
diff --git a/pkgs/tools/misc/chess-tui/default.nix b/pkgs/tools/misc/chess-tui/default.nix
new file mode 100644
index 000000000000..d19b109f95ed
--- /dev/null
+++ b/pkgs/tools/misc/chess-tui/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "chess-tui";
+  version = "1.2.0";
+  src = fetchFromGitHub {
+    owner = "thomas-mauran";
+    repo = "chess-tui";
+    rev = "3343786a521c01128573cdfb9dae1bfe9af10051";
+    hash = "sha256-If2xShHuqdCeasP12ZzwvGJSIKFmqJs0Hv1fBhJKoU4=";
+  };
+
+  cargoHash = "sha256-TT4lVAttlT3knufMslSVxInn9QM0QJ9jyklzwhRikWA=";
+
+  meta = with lib; {
+    description = "A chess TUI implementation in rust";
+    homepage = "https://github.com/thomas-mauran/chess-tui";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ByteSudoer ];
+    mainProgram = "chess-tui";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 750265b61931..2f28a75f6448 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27048,6 +27048,8 @@ with pkgs;
 
   tailspin = callPackage ../tools/misc/tailspin { };
 
+  chess-tui = callPackage ../tools/misc/chess-tui { };
+
   thanos = callPackage ../servers/monitoring/thanos { };
 
   trafficserver = callPackage ../servers/http/trafficserver { };
