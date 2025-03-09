From: "Nik Armstrong" <nikalas.armstrong@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfxtop: Set platforms to linux
Date: Sun, 09 Mar 2025 02:13:40 +0000
Message-ID: <388346.patch.72b7693dfabe@nixpkgs.nixlore.dev>
In-Reply-To: <388346@nixpkgs.nixlore.dev>
References: <388346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388346/commits/72b7693dfabe7813cd59c75dbf55fd1febcbe509
X-GitHub-Login: hangonasecond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfxtop is only compatible with Linux but is currently available on all
platforms in nixpkgs, see issue #342548
---
 pkgs/by-name/zf/zfxtop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zf/zfxtop/package.nix b/pkgs/by-name/zf/zfxtop/package.nix
index 71ac3b1e773f..82a3453ffc0c 100644
--- a/pkgs/by-name/zf/zfxtop/package.nix
+++ b/pkgs/by-name/zf/zfxtop/package.nix
@@ -21,6 +21,7 @@ buildGoModule rec {
     description = "fetch top for gen Z with X written by bubbletea enjoyer";
     homepage = "https://github.com/ssleert/zfxtop";
     license = licenses.bsd2;
+    platforms = platforms.linux;
     maintainers = with maintainers; [ wozeparrot ];
     mainProgram = "zfxtop";
   };
