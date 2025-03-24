From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] thepeg: as broken on macOS
Date: Mon, 24 Mar 2025 10:35:06 +0000
Message-ID: <392675.patch.4f7feb968528@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/4f7feb9685286ec9f3bcb4d1496af51c9af9deba
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thepeg/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/th/thepeg/package.nix b/pkgs/by-name/th/thepeg/package.nix
index 32d72e288e87..d42296a1bb0c 100644
--- a/pkgs/by-name/th/thepeg/package.nix
+++ b/pkgs/by-name/th/thepeg/package.nix
@@ -55,6 +55,12 @@ stdenv.mkDerivation rec {
     description = "Toolkit for High Energy Physics Event Generation";
     homepage = "https://herwig.hepforge.org/";
     license = licenses.gpl3Only;
+    # Broken on macOS/clang?
+    #        > ../include/ThePEG/Config/std.h:101:12: error: no member named 'mem_fun' in namespace 'std'; did you mean 'mem_fn'?
+    #   >   101 | using std::mem_fun;
+    #   >       |       ~~~~~^~~~~~~
+    #   >       |            mem_fn
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [ veprbl ];
     platforms = platforms.unix;
   };
