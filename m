From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejusja@wix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add inotify-info
Date: Mon, 05 Feb 2024 12:50:39 +0000
Message-ID: <286484.patch.6fe06f523a75@nixpkgs.nixlore.dev>
In-Reply-To: <286484@nixpkgs.nixlore.dev>
References: <286484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286484/commits/6fe06f523a75cc8bf62f44f4cb68abb0fa664b28
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 pkgs/by-name/in/inotify-info/package.nix      | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/in/inotify-info/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 740f8bc93686..23eb38d8e360 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -257,6 +257,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `libass` now uses the native CoreText backend on Darwin, which may fix subtitle rendering issues with `mpv`, `ffmpeg`, etc.
 
+- [inotify-info](https://github.com/mikesart/inotify-info), a command-line utility to track inotify watches, was added.
+
 - [Lilypond](https://lilypond.org/index.html) and [Denemo](https://www.denemo.org) are now compiled with Guile 3.0.
 
 - The following options of the Nextcloud module were moved into [`services.nextcloud.settings`](#opt-services.nextcloud.settings) and renamed to match the name from Nextcloud's `config.php`:
diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
new file mode 100644
index 000000000000..b018fff04673
--- /dev/null
+++ b/pkgs/by-name/in/inotify-info/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "inotify-info";
+  version = "unstable-2024-01-06";
+
+  src = fetchFromGitHub {
+    owner = "mikesart";
+    repo = pname;
+    rev = "a7ff6fa62ed96ec5d2195ef00756cd8ffbf23ae1";
+    sha256 = "sha256-yY+hjdb5J6dpFkIMMUWvZlwoGT/jqOuQIcFp3Dv+qB8=";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    cp "_release/inotify-info" "$out/bin/"
+  '';
+
+  meta = with lib; {
+    description = "Easily track down the number of inotify watches, instances, and which files are being watched.";
+    homepage = "https://github.com/mikesart/inotify-info";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.motiejus ];
+  };
+}
