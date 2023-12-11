From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] davinci-resolve: passthru underlying drv
Date: Mon, 11 Dec 2023 15:36:52 +0000
Message-ID: <273578.patch.0d9e0b3b3a14@nixpkgs.nixlore.dev>
In-Reply-To: <273578@nixpkgs.nixlore.dev>
References: <273578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273578/commits/0d9e0b3b3a14dfae72c7e191353c31484a2aa917
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise getting it is…non-trivial.

(cherry picked from commit 8e2b31fedb1ad028db7b11df8236f581e1b76b2e)
---
 pkgs/applications/video/davinci-resolve/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index b258f9ad99c2..e9d5afdec660 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -224,6 +224,8 @@ buildFHSEnv {
     ''
   }";
 
+  passthru = { inherit davinci; };
+
   meta = with lib; {
     description = "Professional video editing, color, effects and audio post-processing";
     homepage = "https://www.blackmagicdesign.com/products/davinciresolve";
