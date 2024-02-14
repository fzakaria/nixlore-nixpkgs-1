From: "Sebastian Krohn" <seb@ds.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k5prog: move to by-name
Date: Wed, 14 Feb 2024 09:02:23 +0000
Message-ID: <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
In-Reply-To: <288751@nixpkgs.nixlore.dev>
References: <288751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288751/commits/1d1fffe54aa7bbbc6018c573cff30d637f1ae274
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/k5prog/default.nix | 35 ----------------------
 pkgs/by-name/k5/k5prog/package.nix         | 35 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/applications/radio/k5prog/default.nix
 create mode 100644 pkgs/by-name/k5/k5prog/package.nix

diff --git a/pkgs/applications/radio/k5prog/default.nix b/pkgs/applications/radio/k5prog/default.nix
deleted file mode 100644
index a88718e83746..000000000000
--- a/pkgs/applications/radio/k5prog/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gsettings-desktop-schemas
-, unstableGitUpdater
-}:
-
-stdenv.mkDerivation rec {
-  pname = "k5prog";
-  version = "unstable-2023-12-29";
-
-  src = fetchFromGitHub {
-    owner = "sq5bpf";
-    repo = "k5prog";
-    rev = "241ab18b61f6d8933fecf60643fe94322fbf4198";
-    hash = "sha256-uzhTYCpNjm/I+qlHUF6t9+hGjAvXFlzUM34SAxX5OjE=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp k5prog $out/bin/
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/sq5bpf/k5prog.git";
-  };
-
-  meta = with lib; {
-    description = "Quansheng UV-K5 EEPROM and flash programmer";
-    homepage = "https://github.com/sq5bpf/k5prog";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ dramaturg ];
-  };
-}
diff --git a/pkgs/by-name/k5/k5prog/package.nix b/pkgs/by-name/k5/k5prog/package.nix
new file mode 100644
index 000000000000..a88718e83746
--- /dev/null
+++ b/pkgs/by-name/k5/k5prog/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gsettings-desktop-schemas
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "k5prog";
+  version = "unstable-2023-12-29";
+
+  src = fetchFromGitHub {
+    owner = "sq5bpf";
+    repo = "k5prog";
+    rev = "241ab18b61f6d8933fecf60643fe94322fbf4198";
+    hash = "sha256-uzhTYCpNjm/I+qlHUF6t9+hGjAvXFlzUM34SAxX5OjE=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp k5prog $out/bin/
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/sq5bpf/k5prog.git";
+  };
+
+  meta = with lib; {
+    description = "Quansheng UV-K5 EEPROM and flash programmer";
+    homepage = "https://github.com/sq5bpf/k5prog";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ dramaturg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5dad6699e20..47d842460f08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5769,8 +5769,6 @@ with pkgs;
 
   jwx = callPackage ../tools/security/jwx { } ;
 
-  k5prog = callPackage ../applications/radio/k5prog { };
-
   kapacitor = callPackage ../servers/monitoring/kapacitor { };
 
   karma = callPackage ../servers/monitoring/karma { };
