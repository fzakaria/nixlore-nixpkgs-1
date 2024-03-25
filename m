From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mupdf-headless: fix meta.mainProgram
Date: Mon, 25 Mar 2024 01:01:51 +0000
Message-ID: <298783.patch.f9eb9258cafd@nixpkgs.nixlore.dev>
In-Reply-To: <298783@nixpkgs.nixlore.dev>
References: <298783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298783/commits/f9eb9258cafd8359292be9c413a58590ee291dc7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 492722d33f49..658ac97150bd 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -210,6 +210,6 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ vrthra fpletz lilyinstarlight ];
     platforms = platforms.unix;
-    mainProgram = "mupdf";
+    mainProgram = if (enableGL || enableX11) then "mupdf" else "mutool";
   };
 }
