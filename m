From: "poscat" <poscat@poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: 1.11.3 -> 1.12.0, fix external plugin issue
Date: Tue, 26 Nov 2024 21:31:49 +0000
Message-ID: <359426.patch.e170ee7cfccd@nixpkgs.nixlore.dev>
In-Reply-To: <359426@nixpkgs.nixlore.dev>
References: <359426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359426/commits/e170ee7cfccd961c2fa24df7629ed4c924a09165
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coredns/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 3cda1b6cf1dc..988fbd433561 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -5,7 +5,7 @@
 , installShellFiles
 , nixosTests
 , externalPlugins ? []
-, vendorHash ? "sha256-mp+0/DQTNsgAZTnLqcQq1HVLAfKr5vUGYSZlIvM7KpE="
+, vendorHash ? "sha256-KXie4VeuGdid1d0GkQoYJtWcrJOWpX8acnN7u7/Wj0s="
 }:
 
 let
@@ -15,13 +15,13 @@ let
     builtins.map ({name, repo, version}: "${repo}@${version}") attrs;
 in buildGoModule rec {
   pname = "coredns";
-  version = "1.11.3";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "coredns";
     repo = "coredns";
     rev = "v${version}";
-    sha256 = "sha256-8LZMS1rAqEZ8k1IWSRkQ2O650oqHLP0P31T8oUeE4fw=";
+    sha256 = "sha256-Rqsvy7fvSCtF+k9XRiySZCt9umWT5dWze3FSkLWaxV8=";
   };
 
   inherit vendorHash;
@@ -35,6 +35,7 @@ in buildGoModule rec {
     for plugin in ${builtins.toString (attrsToPlugins externalPlugins)}; do echo $plugin >> plugin.cfg; done
     for src in ${builtins.toString (attrsToSources externalPlugins)}; do go get $src; done
     GOOS= GOARCH= go generate
+    go mod tidy
     go mod vendor
   '';
 
@@ -85,6 +86,6 @@ in buildGoModule rec {
     description = "DNS server that runs middleware";
     mainProgram = "coredns";
     license = licenses.asl20;
-    maintainers = with maintainers; [ rushmorem rtreffer deltaevo ];
+    maintainers = with maintainers; [ rushmorem rtreffer deltaevo poscat ];
   };
 }
