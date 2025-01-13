From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wipe: Do not strip binary during install
Date: Mon, 13 Jan 2025 13:01:31 +0000
Message-ID: <373438.patch.f292fa21d79a@nixpkgs.nixlore.dev>
In-Reply-To: <373438@nixpkgs.nixlore.dev>
References: <373438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373438/commits/f292fa21d79a410a8d75808fd8a033edd11d8dd9
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipe/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
index 27864e89ba6d..889b6beaf095 100644
--- a/pkgs/by-name/wi/wipe/package.nix
+++ b/pkgs/by-name/wi/wipe/package.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation rec {
     sha256 = "180snqvh6k6il6prb19fncflf2jcvkihlb4w84sbndcv1wvicfa6";
   };
 
+  postPatch = ''
+    # Do not strip binary during install
+    substituteInPlace Makefile.in \
+      --replace-fail '$(INSTALL_BIN) -s' '$(INSTALL_BIN)'
+  '';
+
   nativeBuildInputs = [ autoreconfHook ];
 
   # fdatasync is undocumented on darwin with no header file which breaks the build.
