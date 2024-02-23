From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] losslesscut-bin.x86_64-appimage: fix overriding
Date: Fri, 23 Feb 2024 19:09:35 +0000
Message-ID: <290953.patch.0bc61c1a2ba4@nixpkgs.nixlore.dev>
In-Reply-To: <290953@nixpkgs.nixlore.dev>
References: <290953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290953/commits/0bc61c1a2ba4657a4b51769c4a9190a7d95f75d5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attach attributes `pname` and `version` through `<pkg>.overrideAttrs`
instead of direct update to ensure that they survive across overriding.
---
 .../video/losslesscut-bin/build-from-appimage.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/losslesscut-bin/build-from-appimage.nix b/pkgs/applications/video/losslesscut-bin/build-from-appimage.nix
index d75adb88f359..f2f8f541a04f 100644
--- a/pkgs/applications/video/losslesscut-bin/build-from-appimage.nix
+++ b/pkgs/applications/video/losslesscut-bin/build-from-appimage.nix
@@ -53,6 +53,7 @@ in
     platforms = [ "x86_64-linux" ];
     mainProgram = "losslesscut";
   };
-}) // {
+}).overrideAttrs (finalAttrs: previousAttrs: {
   inherit pname version;
-}
+  name = "${finalAttrs.pname}-${finalAttrs.version}";
+})
