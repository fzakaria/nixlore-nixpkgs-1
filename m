From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] elmerfem: mark as broken on macOS
Date: Mon, 24 Mar 2025 10:35:02 +0000
Message-ID: <392675.patch.fcb6eb6ad6fc@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/fcb6eb6ad6fcaedd35c5500682db515aca9b5313
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elmerfem/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
index 69f74962be25..0e8595034ba0 100644
--- a/pkgs/by-name/el/elmerfem/package.nix
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -81,6 +81,8 @@ stdenv.mkDerivation rec {
       wulfsta
       broke
     ];
+    # cannot find openmp
+    broken = stdenv.hostPlatform.isDarwin;
     license = licenses.lgpl21;
   };
 
