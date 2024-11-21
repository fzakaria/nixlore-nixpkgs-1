From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] cloak: move to by-name
Date: Thu, 21 Nov 2024 08:48:21 +0000
Message-ID: <357828.patch.0c94fb56a695@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/0c94fb56a695baa19f793ec4cf32825b5fb5f43c
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cloak/default.nix | 23 -----------------------
 pkgs/by-name/cl/cloak/package.nix        | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/applications/misc/cloak/default.nix
 create mode 100644 pkgs/by-name/cl/cloak/package.nix

diff --git a/pkgs/applications/misc/cloak/default.nix b/pkgs/applications/misc/cloak/default.nix
deleted file mode 100644
index 3857e458864a..000000000000
--- a/pkgs/applications/misc/cloak/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cloak";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "evansmurithi";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Pd2aorsXdHB1bs609+S5s+WV5M1ql48yIKaoN8SEvsg=";
-  };
-
-  cargoHash = "sha256-m11A5fcJzWoDZglrr2Es1V5ZJNepEkGeIRVhexJ7jws=";
-
-  meta = with lib; {
-    homepage = "https://github.com/evansmurithi/cloak";
-    description = "Command-line OTP authenticator application";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mvs ];
-    mainProgram = "cloak";
-  };
-}
diff --git a/pkgs/by-name/cl/cloak/package.nix b/pkgs/by-name/cl/cloak/package.nix
new file mode 100644
index 000000000000..3857e458864a
--- /dev/null
+++ b/pkgs/by-name/cl/cloak/package.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cloak";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "evansmurithi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Pd2aorsXdHB1bs609+S5s+WV5M1ql48yIKaoN8SEvsg=";
+  };
+
+  cargoHash = "sha256-m11A5fcJzWoDZglrr2Es1V5ZJNepEkGeIRVhexJ7jws=";
+
+  meta = with lib; {
+    homepage = "https://github.com/evansmurithi/cloak";
+    description = "Command-line OTP authenticator application";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mvs ];
+    mainProgram = "cloak";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b6a0bee6a3b..5c5b92e4b574 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -290,8 +290,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  cloak = callPackage ../applications/misc/cloak { };
-
   cotp = callPackage ../applications/misc/cotp { };
 
   cope = callPackage ../by-name/co/cope/package.nix {
