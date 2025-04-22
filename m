From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] android-studio: fix for bot not requesting maintainers
Date: Tue, 22 Apr 2025 15:05:48 +0000
Message-ID: <400867.patch.605cd1c7223a@nixpkgs.nixlore.dev>
In-Reply-To: <400867@nixpkgs.nixlore.dev>
References: <400867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400867/commits/605cd1c7223acd9b5ab5e74ebbcc5522c7cee147
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2727348475

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/applications/editors/android-studio/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index c3bbe5a74d13..00c4934e6c47 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -344,6 +344,7 @@ let
             ."${channel}";
           mainProgram = pname;
           sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+          position = "pkgs/applications/editors/android-studio/common.nix:303";
         };
       }
       ''
