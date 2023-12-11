From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] davinci-resolve: fix missing version in meta
Date: Mon, 11 Dec 2023 15:36:56 +0000
Message-ID: <273578.patch.e0fe88ff3ad5@nixpkgs.nixlore.dev>
In-Reply-To: <273578@nixpkgs.nixlore.dev>
References: <273578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273578/commits/e0fe88ff3ad5e89065a9af7049cd021e4e75e131
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/253232

(cherry picked from commit c63eb5c260bbc101e833f7a3a9ef1df72010bdc3)
---
 pkgs/applications/video/davinci-resolve/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index adfbe10a4315..e8b1d88f1fa2 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -179,7 +179,9 @@ let
   );
 in
 buildFHSEnv {
-  name = davinci.pname;
+  inherit (davinci) pname version;
+  name = null;
+
   targetPkgs = pkgs: with pkgs; [
     alsa-lib
     aprutil
