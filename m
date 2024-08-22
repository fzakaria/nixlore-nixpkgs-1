From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] murex: make package a shellPackage
Date: Thu, 22 Aug 2024 00:05:47 +0000
Message-ID: <336428.patch.e9d0064b02c2@nixpkgs.nixlore.dev>
In-Reply-To: <336428@nixpkgs.nixlore.dev>
References: <336428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336428/commits/e9d0064b02c2d03b95ad73c1387f3d2a2c2ba1b1
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/murex/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/shells/murex/default.nix b/pkgs/shells/murex/default.nix
index 66d24292ce8a..871b07bc6e03 100644
--- a/pkgs/shells/murex/default.nix
+++ b/pkgs/shells/murex/default.nix
@@ -25,4 +25,8 @@ buildGoModule rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ dit7ya kashw2 ];
   };
+
+  passthru = {
+    shellPath = "/bin/murex";
+  };
 }
