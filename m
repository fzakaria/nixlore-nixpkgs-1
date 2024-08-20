From: "CrepeGoat" <awqatty.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghdl: enable builds on "x86_64-darwin"
Date: Tue, 20 Aug 2024 03:25:07 +0000
Message-ID: <335975.patch.5a4b67f2d7c2@nixpkgs.nixlore.dev>
In-Reply-To: <335975@nixpkgs.nixlore.dev>
References: <335975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335975/commits/5a4b67f2d7c22c595897099adcc5860d2017c009
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghdl/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghdl/package.nix b/pkgs/by-name/gh/ghdl/package.nix
index 5125f463e6d9..5ea4cc9962bd 100644
--- a/pkgs/by-name/gh/ghdl/package.nix
+++ b/pkgs/by-name/gh/ghdl/package.nix
@@ -120,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "ghdl";
     maintainers = with lib.maintainers; [ lucus16 thoughtpolice ];
-    platforms = lib.platforms.linux;
+    platforms =
+      lib.platforms.linux
+      ++ stdenv.optionals (backend == "mcode" || backend == "llvm") [ "x86_64-darwin" ];
   };
 })
