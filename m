From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] davinci-resolve: Copy desktop item to FHS env
Date: Tue, 17 Sep 2024 19:29:59 +0000
Message-ID: <342620.patch.2138eef822d3@nixpkgs.nixlore.dev>
In-Reply-To: <342620@nixpkgs.nixlore.dev>
References: <342620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342620/commits/2138eef822d3a7aff96367b61a2b09d1652d0ba7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d19f0f5b15f663df3dcb3ff93b46ef028b87a8af)
---
 pkgs/applications/video/davinci-resolve/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 86ff8786e566..c65e5a652841 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -254,6 +254,11 @@ buildFHSEnv {
     ''
   }";
 
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    ln -s ${davinci}/share/applications/*.desktop $out/share/applications/
+  '';
+
   passthru = {
     inherit davinci;
     updateScript = lib.getExe (writeShellApplication {
