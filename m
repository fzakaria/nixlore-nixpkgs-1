From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] jetbrains.plugins: change tests to run in idea-community
Date: Mon, 24 Feb 2025 17:11:56 +0000
Message-ID: <384811.patch.9a39cbb755ba@nixpkgs.nixlore.dev>
In-Reply-To: <384811@nixpkgs.nixlore.dev>
References: <384811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384811/commits/9a39cbb755baaa0bbef91a0fc95f39d36d376df3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we can build it in OfBorg.
---
 pkgs/applications/editors/jetbrains/plugins/tests.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index bd1ca3199138..b80e190fc6d5 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -27,8 +27,9 @@
     in
     writeText "jb-ides" paths;
 
-  clion-with-vim = jetbrains.plugins.addPlugins jetbrains.clion [
+  idea-ce-with-plugins = jetbrains.plugins.addPlugins jetbrains.idea-community [
     "ideavim"
+    "nixidea"
     # test JAR plugins
     "wakatime"
   ];
