From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] puredata: include error function in header
Date: Mon, 06 Jan 2025 17:03:21 +0000
Message-ID: <371495.patch.e5760c3eaa6b@nixpkgs.nixlore.dev>
In-Reply-To: <371495@nixpkgs.nixlore.dev>
References: <371495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371495/commits/e5760c3eaa6b12a8f9b226205d5171b687d7d5c4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/puredata/default.nix        |  5 +++++
 pkgs/applications/audio/puredata/expose-error.patch | 13 +++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/audio/puredata/expose-error.patch

diff --git a/pkgs/applications/audio/puredata/default.nix b/pkgs/applications/audio/puredata/default.nix
index 32eef50a1068..7f49c31fd38c 100644
--- a/pkgs/applications/audio/puredata/default.nix
+++ b/pkgs/applications/audio/puredata/default.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-hcPUvTYgtAHntdWEeHoFIIKylMTE7us1g9dwnZP9BMI=";
   };
 
+  patches = [
+    # expose error function used by dependents
+    ./expose-error.patch
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     gettext
diff --git a/pkgs/applications/audio/puredata/expose-error.patch b/pkgs/applications/audio/puredata/expose-error.patch
new file mode 100644
index 000000000000..3d7d4103d40b
--- /dev/null
+++ b/pkgs/applications/audio/puredata/expose-error.patch
@@ -0,0 +1,13 @@
+diff --git a/src/m_pd.h b/src/m_pd.h
+index c658fa5..a3a506c 100644
+--- a/src/m_pd.h
++++ b/src/m_pd.h
+@@ -8,6 +8,8 @@
+ extern "C" {
+ #endif
+ 
++extern void error(const char* fmt, ...);
++
+ #define PD_MAJOR_VERSION 0
+ #define PD_MINOR_VERSION 54
+ #define PD_BUGFIX_VERSION 1
