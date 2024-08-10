From: "huggy" <i@huggy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mp4fpsmod: init at 0.27
Date: Sat, 10 Aug 2024 09:10:51 +0000
Message-ID: <333636.patch.a2faa154b2d8@nixpkgs.nixlore.dev>
In-Reply-To: <333636@nixpkgs.nixlore.dev>
References: <333636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333636/commits/a2faa154b2d8f05ba4feca70b428a0c527e6382d
X-GitHub-Login: makeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/mp/mp4fpsmod/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Update pkgs/by-name/mp/mp4fpsmod/package.nix

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

mp4fpsmod: #333636 platforms.all -> lib.platforms.all

Update pkgs/by-name/mp/mp4fpsmod/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

platforms.all to platforms.unix(does not support windows)

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/mp/mp4fpsmod/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/mp/mp4fpsmod/package.nix

diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
new file mode 100644
index 000000000000..9f8710d38178
--- /dev/null
+++ b/pkgs/by-name/mp/mp4fpsmod/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mp4fpsmod";
+  version = "0.27-unstable-2023-12-30";
+
+  src = fetchFromGitHub {
+    owner = "nu774";
+    repo = "mp4fpsmod";
+    rev = "e2dd065012f4d2c7e42d4acdefee2ffdc50d3d86";
+    hash = "sha256-54pkjlvLLi4pLlQA/l+v4Mx5HlloR6GiB2GP71A0x/g=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  enableParallelBuilding = true;
+
+  preConfigure = ''
+    ./bootstrap.sh
+  '';
+
+  meta = with lib; {
+    description = "Tiny mp4 time code editor";
+    longDescription = ''
+      Tiny mp4 time code editor. You can use this for changing fps,
+      delaying audio tracks, executing DTS compression, extracting
+      time codes of mp4.
+    '';
+    inherit (src.meta) homepage;
+    license = with licenses; [
+      # All files are distributed as Public Domain, except for the followings:
+      publicDomain
+      mpl11 # mp4v2
+      boost # Boost
+      bsd2 # FreeBSD CVS
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ huggy ];
+    mainProgram = "mp4fpsmod";
+  };
+}
