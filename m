From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ddclient: set meta.mainProgram
Date: Sun, 15 Oct 2023 16:01:57 +0000
Message-ID: <261241.patch.6796985bbd6c@nixpkgs.nixlore.dev>
In-Reply-To: <261241@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241/commits/6796985bbd6c005a6d1383379dd750f0eae969e0
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To silence warning from lib.getExe.
---
 pkgs/tools/networking/ddclient/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
index 9d8aa47e2552..6477c5b185c0 100644
--- a/pkgs/tools/networking/ddclient/default.nix
+++ b/pkgs/tools/networking/ddclient/default.nix
@@ -48,5 +48,6 @@ perlPackages.buildPerlPackage rec {
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ bjornfor ];
+    mainProgram = "ddclient";
   };
 }
