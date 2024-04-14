From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] wttrbar: pkgs/applications/misc -> pkgs/by-name
Date: Sun, 14 Apr 2024 04:14:05 +0000
Message-ID: <303961.patch.237cbe4d5378@nixpkgs.nixlore.dev>
In-Reply-To: <303961@nixpkgs.nixlore.dev>
References: <303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303961/commits/237cbe4d5378f4d67d3959ef85beb08f448bef33
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wttrbar/default.nix | 33 ----------------------
 pkgs/by-name/wt/wttrbar/package.nix        | 33 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/misc/wttrbar/default.nix
 create mode 100644 pkgs/by-name/wt/wttrbar/package.nix

diff --git a/pkgs/applications/misc/wttrbar/default.nix b/pkgs/applications/misc/wttrbar/default.nix
deleted file mode 100644
index 6cba42d0c158..000000000000
--- a/pkgs/applications/misc/wttrbar/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, darwin
-, nix-update-script
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wttrbar";
-  version = "0.9.4";
-
-  src = fetchFromGitHub {
-    owner = "bjesus";
-    repo = "wttrbar";
-    rev = version;
-    hash = "sha256-kRrVqUfkrSK/9z3Hj4J+mKcdV7JdTzjhxlVRa/kf8sw=";
-  };
-
-  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [ Security SystemConfiguration ]);
-
-  cargoHash = "sha256-HxSyGME95FWR5VwodmrMUX0jPlfE9SJV0WBbICuuTok=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "A simple but detailed weather indicator for Waybar using wttr.in";
-    homepage = "https://github.com/bjesus/wttrbar";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ khaneliman ];
-    mainProgram = "wttrbar";
-  };
-}
diff --git a/pkgs/by-name/wt/wttrbar/package.nix b/pkgs/by-name/wt/wttrbar/package.nix
new file mode 100644
index 000000000000..6cba42d0c158
--- /dev/null
+++ b/pkgs/by-name/wt/wttrbar/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, darwin
+, nix-update-script
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wttrbar";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "bjesus";
+    repo = "wttrbar";
+    rev = version;
+    hash = "sha256-kRrVqUfkrSK/9z3Hj4J+mKcdV7JdTzjhxlVRa/kf8sw=";
+  };
+
+  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [ Security SystemConfiguration ]);
+
+  cargoHash = "sha256-HxSyGME95FWR5VwodmrMUX0jPlfE9SJV0WBbICuuTok=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A simple but detailed weather indicator for Waybar using wttr.in";
+    homepage = "https://github.com/bjesus/wttrbar";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    mainProgram = "wttrbar";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c43bbd280c44..8f00a2da82b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41287,8 +41287,6 @@ with pkgs;
 
   sirikali = libsForQt5.callPackage ../tools/security/sirikali { };
 
-  wttrbar = callPackage ../applications/misc/wttrbar { };
-
   wpm = callPackage ../applications/misc/wpm { };
 
   weggli = callPackage ../tools/security/weggli { };
