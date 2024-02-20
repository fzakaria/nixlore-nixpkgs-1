From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbd: init at 1.37
Date: Tue, 20 Feb 2024 21:35:04 +0000
Message-ID: <290280.patch.8cdaf9cd1492@nixpkgs.nixlore.dev>
In-Reply-To: <290280@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280/commits/8cdaf9cd14923c24351927c06c0636fcbfadad6e
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbd/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sb/sbd/package.nix

diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
new file mode 100644
index 000000000000..9775acc15fbd
--- /dev/null
+++ b/pkgs/by-name/sb/sbd/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sbd";
+  version = "1.37";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20220626230420/http://www.tigerteam.se/dl/sbd/sbd-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Qt5Q3PynV80DAXxuVqx6L4dTKgjnBDQjzSDZEf1kX10=";
+  };
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "CC=cc"
+  ];
+
+  buildFlags = lib.optional stdenv.isLinux "unix"
+               ++ lib.optional stdenv.isDarwin "darwin";
+
+  meta = with lib; {
+    description = "Netcat-clone, portable, offers strong encryption - features AES-128-CBC + HMAC-SHA1 encryption, program execution, choosing source port, continuous reconnection with delay and more";
+    mainProgram = "sbd";
+    homepage = "https://web.archive.org/web/20220626230420/http://www.tigerteam.se/dl/sbd/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ d3vil0p3r ];
+    platforms = platforms.unix;
+  };
+})
