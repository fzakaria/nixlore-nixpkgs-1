From: =?utf-8?q?Barnab=C3=A9_BALP?= <contact@barnabebalp.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwknop: pull fix snprintf buffer length when using gpg
Date: Tue, 16 Jan 2024 22:27:20 +0000
Message-ID: <281409.patch.e5a4ac49b488@nixpkgs.nixlore.dev>
In-Reply-To: <281409@nixpkgs.nixlore.dev>
References: <281409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281409/commits/e5a4ac49b488e193555383b3b4d2cbd4c6ca9195
X-GitHub-Login: bbalp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/fwknop/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/fwknop/default.nix b/pkgs/tools/security/fwknop/default.nix
index 6c4ce6507657..ced06d431f7b 100644
--- a/pkgs/tools/security/fwknop/default.nix
+++ b/pkgs/tools/security/fwknop/default.nix
@@ -33,6 +33,14 @@ stdenv.mkDerivation rec {
       url = "https://github.com/mrash/fwknop/commit/bee7958532338499e35c19e75937891c8113f7de.patch";
       hash = "sha256-lrro5dSDR0Zz9aO3bV5vFFADNJjoDR9z6P5lFYWyLW8=";
     })
+
+    # Pull patch pending upstream inclusion to fix snprintf buffer length when using gpg:
+    #   https://github.com/mrash/fwknop/pull/359
+    (fetchpatch {
+      name = "gpg-snprintf.patch";
+      url = "https://github.com/mrash/fwknop/commit/b246eeccc53d663640d763fe9f06baadf8c9883e.patch";
+      sha256 = "sha256-Oca0A4lEbYX5ZwrhAAvSkxbjpKkzFDjQRVGto9YoUyA=";
+    })
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
