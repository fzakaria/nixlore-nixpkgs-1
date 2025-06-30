From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_34-bin: mark as insecure because it's EOL
Date: Mon, 30 Jun 2025 10:17:59 +0000
Message-ID: <421203.patch.3f3ff0ff414c@nixpkgs.nixlore.dev>
In-Reply-To: <421203@nixpkgs.nixlore.dev>
References: <421203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421203/commits/3f3ff0ff414c69f20fd502c91367f30939ea795a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/blob/e4c37e4b38195bd0cf7f0ae8257ac6d7fd5e4603/docs/tutorial/electron-timelines.md
(cherry picked from commit 4d9871f2b29d5ea0f6c6abb987023d28b7451632)
---
 pkgs/development/tools/electron/binary/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index fc526ec15c7f..8bd49c6ed39c 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -58,7 +58,7 @@ let
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
-    knownVulnerabilities = optional (versionOlder version "34.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = optional (versionOlder version "35.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher =
