From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nuv: remove breakpointHook from nativeBuildInputs
Date: Fri, 30 Aug 2024 23:35:22 +0000
Message-ID: <338497.patch.558fc2db774e@nixpkgs.nixlore.dev>
In-Reply-To: <338497@nixpkgs.nixlore.dev>
References: <338497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338497/commits/558fc2db774e371da51ea04043b948e53244a15b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuv/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
index 386828568104..f4ae78469d9f 100644
--- a/pkgs/by-name/nu/nuv/package.nix
+++ b/pkgs/by-name/nu/nuv/package.nix
@@ -4,7 +4,6 @@
 , fetchFromGitHub
 , buildGoModule
 , makeWrapper
-, breakpointHook
 , jq
 , curl
 , kubectl
@@ -32,7 +31,7 @@ buildGoModule {
   subPackages = [ "." ];
   vendorHash = "sha256-JkQbQ2NEaumXbAfsv0fNiQf/EwMs3SDLHvu7c/bU7fU=";
 
-  nativeBuildInputs = [ makeWrapper jq curl breakpointHook ];
+  nativeBuildInputs = [ makeWrapper jq curl ];
 
   ldflags = [
     "-s"
