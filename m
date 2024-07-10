From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kup: init at 0.10.0
Date: Wed, 10 Jul 2024 22:15:24 +0000
Message-ID: <326205.patch.035f0e6936ac@nixpkgs.nixlore.dev>
In-Reply-To: <326205@nixpkgs.nixlore.dev>
References: <326205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326205/commits/035f0e6936acc392398ecbe827421d8f9f60bc5f
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix          |  1 +
 pkgs/kde/misc/kup/default.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/kde/misc/kup/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index f0938a1b6882..6fd2d2232c5d 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -68,6 +68,7 @@
       kio-fuse = self.callPackage ./misc/kio-fuse {};
       ktextaddons = self.callPackage ./misc/ktextaddons {};
       kunifiedpush = self.callPackage ./misc/kunifiedpush {};
+      kup = self.callPackage ./misc/kup {};
       kweathercore = self.callPackage ./misc/kweathercore {};
       marknote = self.callPackage ./misc/marknote {};
       mpvqt = self.callPackage ./misc/mpvqt {};
diff --git a/pkgs/kde/misc/kup/default.nix b/pkgs/kde/misc/kup/default.nix
new file mode 100644
index 000000000000..420b6bc72c5d
--- /dev/null
+++ b/pkgs/kde/misc/kup/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, mkKdeDerivation
+, fetchFromGitLab
+, libgit2
+}:
+mkKdeDerivation rec {
+  pname = "kup";
+  version = "0.10.0";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "system";
+    repo = "kup";
+    rev = "${pname}-${version}";
+    hash = "sha256-G/GXmcQI1OBnCE7saPHeHDAMeL2WR6nVttMlKV2e01I=";
+  };
+
+  extraBuildInputs = [ libgit2 ];
+
+  meta = with lib; {
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.pwoelfel ];
+  };
+}
