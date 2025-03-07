From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_32-bin: mark as insecure because it's EOL
Date: Fri, 07 Mar 2025 10:44:11 +0000
Message-ID: <387869.patch.7270697ca1b7@nixpkgs.nixlore.dev>
In-Reply-To: <387869@nixpkgs.nixlore.dev>
References: <387869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387869/commits/7270697ca1b79bc692b4c63e44092ac524057fb5
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/blob/d6f4982522efd5917b44d1ceed418e4a0ee7824e/docs/tutorial/electron-timelines.md
(cherry picked from commit 871fbdee7bb06c75b8812c9a33f56589a2379c7b)
---
 pkgs/development/tools/electron/binary/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index f4da25739c2b..d3405a45cc37 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -56,7 +56,7 @@ let
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
-    knownVulnerabilities = optional (versionOlder version "32.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = optional (versionOlder version "33.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher =
