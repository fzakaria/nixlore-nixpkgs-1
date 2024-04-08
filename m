From: "Robert" <6243646+gnubufferoverflows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googleearth-pro: more specific vulnerability description
Date: Mon, 08 Apr 2024 01:32:43 +0000
Message-ID: <302468.patch.fa2d0c69d1a9@nixpkgs.nixlore.dev>
In-Reply-To: <302468@nixpkgs.nixlore.dev>
References: <302468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302468/commits/fa2d0c69d1a9f6d26f72780446842bcfa3969ed3
X-GitHub-Login: gnubufferoverflows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current description of the vulnerabilities in Google Earth Pro is rather vague, so I have added a more detailed decision to help someone evaluate if it is safe to use or not. This is according to:

https://github.com/NixOS/nixpkgs/issues/141239#issuecomment-942911083

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/applications/misc/googleearth-pro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 59912ef6b1ac..2e139b0d71ca 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -120,6 +120,6 @@ mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ friedelino shamilton ];
     platforms = platforms.linux;
-    knownVulnerabilities = [ "Includes vulnerable bundled libraries." ];
+    knownVulnerabilities = [ "Includes vulnerable versions of bundled libraries: openssl, ffmpeg, gdal, and proj." ];
   };
 }
