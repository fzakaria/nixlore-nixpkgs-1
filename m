From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endlessh-go: 20230625-3 -> 2024.0119.1
Date: Sat, 04 May 2024 10:24:39 +0000
Message-ID: <309018.patch.6a67984ae076@nixpkgs.nixlore.dev>
In-Reply-To: <309018@nixpkgs.nixlore.dev>
References: <309018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309018/commits/6a67984ae076908dd92c466911aa7ebabcf0f7b3
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endlessh-go/package.nix | 36 +++++++++++++++++++++++++
 pkgs/servers/endlessh-go/default.nix    | 32 ----------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 36 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/en/endlessh-go/package.nix
 delete mode 100644 pkgs/servers/endlessh-go/default.nix

diff --git a/pkgs/by-name/en/endlessh-go/package.nix b/pkgs/by-name/en/endlessh-go/package.nix
new file mode 100644
index 000000000000..988438ac89f7
--- /dev/null
+++ b/pkgs/by-name/en/endlessh-go/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+}:
+
+buildGoModule rec {
+  pname = "endlessh-go";
+  version = "2024.0119.1";
+
+  src = fetchFromGitHub {
+    owner = "shizunge";
+    repo = "endlessh-go";
+    rev = version;
+    hash = "sha256-CLmlcuRb5dt1oPNdBfx0ql1Zmn/HahcmhVA0k50i6yA=";
+  };
+
+  vendorHash = "sha256-unIyU60IrbiKDIjUf9F2pqqGNIA4gFp5XyQlvx6+xxQ=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [ "-s" "-w" ];
+
+  passthru.tests = {
+    inherit (nixosTests) endlessh-go;
+  };
+
+  meta = with lib; {
+    description = "An implementation of endlessh exporting Prometheus metrics";
+    homepage = "https://github.com/shizunge/endlessh-go";
+    changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${version}";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ azahi ];
+    mainProgram = "endlessh-go";
+  };
+}
diff --git a/pkgs/servers/endlessh-go/default.nix b/pkgs/servers/endlessh-go/default.nix
deleted file mode 100644
index 44c574a316f2..000000000000
--- a/pkgs/servers/endlessh-go/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nixosTests
-}:
-
-buildGoModule rec {
-  pname = "endlessh-go";
-  version = "20230625-3";
-
-  src = fetchFromGitHub {
-    owner = "shizunge";
-    repo = "endlessh-go";
-    rev = version;
-    sha256 = "sha256-ug01nwlUCKe7DkhSJJ9XUU4QHZeH0A2f/oH6wl2VzIc=";
-  };
-
-  vendorHash = "sha256-n7lzSLtR3bUslT6Q1khsFeofSvwuSaBv3n33+HIdssU=";
-
-  ldflags = [ "-s" "-w" ];
-
-  passthru.tests = nixosTests.endlessh-go;
-
-  meta = with lib; {
-    description = "An implementation of endlessh exporting Prometheus metrics";
-    homepage = "https://github.com/shizunge/endlessh-go";
-    changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${version}";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ azahi ];
-    mainProgram = "endlessh-go";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca62e00e4f35..863c86bb55db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7831,8 +7831,6 @@ with pkgs;
 
   endlessh = callPackage ../servers/endlessh { };
 
-  endlessh-go = callPackage ../servers/endlessh-go { };
-
   ericw-tools = callPackage ../applications/misc/ericw-tools { };
 
   cryfs = callPackage ../tools/filesystems/cryfs { };
