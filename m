From: "Kenny MacDermid" <kenny@macdermid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: Add vscodium:// URL handling
Date: Tue, 13 Feb 2024 00:31:57 +0000
Message-ID: <288425.patch.11769cba5fcf@nixpkgs.nixlore.dev>
In-Reply-To: <288425@nixpkgs.nixlore.dev>
References: <288425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288425/commits/11769cba5fcf6e5a08a329a61001f31e1ae1aed0
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In cases where the resulting executable isn't 'code', add a separate
x-scheme-handler for the executable name. This fixes an issue where
attempting to oauth a Gitpod results in an invalid URL because the
callback starts with vscodium://.
---
 pkgs/applications/editors/vscode/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 5000393913c1..501457cc2b2d 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -150,7 +150,8 @@ in
     icon = "vs${executableName}";
     startupNotify = true;
     categories = [ "Utility" "TextEditor" "Development" "IDE" ];
-    mimeTypes = [ "x-scheme-handler/vscode" ];
+    mimeTypes = [ "x-scheme-handler/vscode"
+    ] ++ lib.optional (executableName != "code") "x-scheme-handler/vs${executableName}";
     keywords = [ "vscode" ];
     noDisplay = true;
   };
