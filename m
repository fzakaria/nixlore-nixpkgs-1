From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnids: fix cross build
Date: Tue, 14 Jan 2025 17:00:56 +0000
Message-ID: <373778.patch.c8d6153f3b0c@nixpkgs.nixlore.dev>
In-Reply-To: <373778@nixpkgs.nixlore.dev>
References: <373778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373778/commits/c8d6153f3b0cfb11998fbaf811eba5180f6ba87a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnids/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libnids/package.nix b/pkgs/by-name/li/libnids/package.nix
index 93e31d8804ff..090637b5e7ad 100644
--- a/pkgs/by-name/li/libnids/package.nix
+++ b/pkgs/by-name/li/libnids/package.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation {
     url = "mirror://sourceforge/libnids/libnids-1.24.tar.gz";
     sha256 = "1cblklfdfxcmy0an6xyyzx4l877xdawhjd28daqfsvrh81mb07k1";
   };
+
+  postPatch = ''
+    substituteInPlace src/Makefile.in \
+      --replace-fail ar '${stdenv.cc.targetPrefix}ar'
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libpcap
