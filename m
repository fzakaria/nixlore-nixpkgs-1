From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aw-qt: mark darwin badPlatform
Date: Tue, 05 Nov 2024 03:47:28 +0000
Message-ID: <353754.patch.114019fb417b@nixpkgs.nixlore.dev>
In-Reply-To: <353754@nixpkgs.nixlore.dev>
References: <353754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353754/commits/114019fb417b0256abadc7be35b17e052db8c995
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyobjc dependency not packaged
---
 pkgs/applications/office/activitywatch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index c6b803e64ee5..f07a1e9b561d 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -142,6 +142,7 @@ rec {
       homepage = "https://github.com/ActivityWatch/aw-qt";
       maintainers = with maintainers; [ huantian ];
       license = licenses.mpl20;
+      badPlatforms = lib.platforms.darwin; # requires pyobjc-framework
     };
   };
 
