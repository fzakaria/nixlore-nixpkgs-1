From: "Zack" <speed2exe@live.com.sg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: browser login redirect
Date: Fri, 30 Aug 2024 14:38:40 +0000
Message-ID: <338413.patch.7de2ef370f8e@nixpkgs.nixlore.dev>
In-Reply-To: <338413@nixpkgs.nixlore.dev>
References: <338413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338413/commits/7de2ef370f8e88ceb453b8ad840e1d0cd3444c89
X-GitHub-Login: speed2exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current version, after sign in, the browser does not redirect back to the app with authentication. The following changes adds a mime type associated with `appflowy-flutter` which fixes this issue.
---
 pkgs/applications/office/appflowy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
index 1df4815b6a28..63daff7a735a 100644
--- a/pkgs/applications/office/appflowy/default.nix
+++ b/pkgs/applications/office/appflowy/default.nix
@@ -92,9 +92,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       name = "appflowy";
       desktopName = "AppFlowy";
       comment = finalAttrs.meta.description;
-      exec = "appflowy";
+      exec = "appflowy %U";
       icon = "appflowy";
       categories = [ "Office" ];
+      mimeTypes = [ "x-scheme-handler/appflowy-flutter" ];
     })
   ];
 
