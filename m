From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron_33-bin: mark as insecure because it's EOL
Date: Mon, 12 May 2025 11:04:03 +0000
Message-ID: <406422.patch.40b4b9344257@nixpkgs.nixlore.dev>
In-Reply-To: <406422@nixpkgs.nixlore.dev>
References: <406422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406422/commits/40b4b9344257843bafc1ea66c69a151f84cfb218
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/blob/3041fd66cddac32cd1dc6a129e1edd46fe2c77ce/docs/tutorial/electron-timelines.md
(cherry picked from commit 37c90f2fd20598ccd21e9a89bfb9b24059ca276e)
---
 pkgs/development/tools/electron/binary/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index d3405a45cc37..1c1dd810a77d 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -56,7 +56,7 @@ let
     ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     # https://www.electronjs.org/docs/latest/tutorial/electron-timelines
-    knownVulnerabilities = optional (versionOlder version "33.0.0") "Electron version ${version} is EOL";
+    knownVulnerabilities = optional (versionOlder version "34.0.0") "Electron version ${version} is EOL";
   };
 
   fetcher =
