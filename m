From: "wackbyte" <wackbyte@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lune: mark as broken on darwin
Date: Sun, 14 Jan 2024 21:30:07 +0000
Message-ID: <281019.patch.f03470fe9a19@nixpkgs.nixlore.dev>
In-Reply-To: <281019@nixpkgs.nixlore.dev>
References: <281019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281019/commits/f03470fe9a19579f55ac1db67a8724395efc8d35
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/lune/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/lune/default.nix b/pkgs/development/interpreters/lune/default.nix
index 42d7edfb5deb..6622c572692a 100644
--- a/pkgs/development/interpreters/lune/default.nix
+++ b/pkgs/development/interpreters/lune/default.nix
@@ -59,5 +59,7 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/lune-org/lune/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mpl20;
     maintainers = with maintainers; [ lammermann ];
+    # note: Undefined symbols for architecture x86_64
+    broken = stdenv.isDarwin;
   };
 }
