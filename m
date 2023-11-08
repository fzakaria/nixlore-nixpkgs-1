From: "Demine0" <demine0@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tplay: init at 0.4.5
Date: Wed, 08 Nov 2023 16:48:26 +0000
Message-ID: <266300.patch.ad43388e7016@nixpkgs.nixlore.dev>
In-Reply-To: <266300@nixpkgs.nixlore.dev>
References: <266300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266300/commits/ad43388e70163ecafe4edd1aaf9456d4ec3f402f
X-GitHub-Login: Demine0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tplay/cargo.diff  | 13 ++++++++
 pkgs/by-name/tp/tplay/package.nix | 51 +++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/tp/tplay/cargo.diff
 create mode 100644 pkgs/by-name/tp/tplay/package.nix

diff --git a/pkgs/by-name/tp/tplay/cargo.diff b/pkgs/by-name/tp/tplay/cargo.diff
new file mode 100644
index 000000000000..8248bdb8bd36
--- /dev/null
+++ b/pkgs/by-name/tp/tplay/cargo.diff
@@ -0,0 +1,13 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 0eb70e4..8d81ba0 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -2069,7 +2069,7 @@ checksum = "b6bc1c9ce2b5135ac7f93c72918fc37feb872bdc6a5533a8b85eb4b86bfdae52"
+ 
+ [[package]]
+ name = "tplay"
+-version = "0.4.4"
++version = "0.4.5"
+ dependencies = [
+  "clap",
+  "crossbeam-channel",
diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
new file mode 100644
index 000000000000..619192ddf50a
--- /dev/null
+++ b/pkgs/by-name/tp/tplay/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, clang
+, ffmpeg
+, openssl
+, alsa-lib
+, libclang
+, opencv
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tplay";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    owner = "maxcurzi";
+    repo = "tplay";
+    rev =  "v${version}";
+    hash = "sha256-qt5I5rel88NWJZ6dYLCp063PfVmGTzkUUKgF3JkhLQk=";
+  };
+
+  cargoHash = "sha256-0kHh7Wb9Dp+t2G9/Kz/3K43bQdFCl+q2Vc3W32koc2I=";
+  cargoPatches = [ ./cargo.diff ];
+  checkFlags = [
+        # requires network access
+    "--skip=pipeline::image_pipeline::tests::test_process"
+    "--skip=pipeline::image_pipeline::tests::test_to_ascii"
+    "--skip=pipeline::image_pipeline::tests::test_to_ascii_ext"
+    "--skip=pipeline::runner::tests::test_time_to_send_next_frame"
+  ];
+
+  nativeBuildInputs = [ pkg-config clang ffmpeg ];
+  buildInputs = [
+    openssl.dev
+    alsa-lib.dev
+    libclang.lib
+    ffmpeg.dev
+    opencv
+  ];
+
+  env.LIBCLANG_PATH = "${libclang.lib}/lib";
+
+  meta = {
+    description = "Terminal Media Player";
+    homepage = "https://github.com/maxcurzi/tplay";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ demine ];
+  };
+}
