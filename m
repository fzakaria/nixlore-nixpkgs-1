From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: fix vendor breakage
Date: Wed, 09 Apr 2025 23:21:01 +0000
Message-ID: <397520.patch.319b003408d0@nixpkgs.nixlore.dev>
In-Reply-To: <397520@nixpkgs.nixlore.dev>
References: <397520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397520/commits/319b003408d05075bb350b757234d818bd96f5d6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postConfigure isn't inherited by the goModules vendor
---
 pkgs/applications/networking/cluster/terraform/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index ae0e0de7ba56..b5435fb839bb 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -45,7 +45,7 @@ let
           "-X 'github.com/hashicorp/terraform/version.dev=no'"
         ];
 
-        postConfigure = ''
+        postPatch = ''
           # Between go 1.23 and 1.24 the following GODEBUG setting was removed, and a new
           # similar one was added.
           # https://github.com/golang/go/issues/72111
@@ -54,7 +54,8 @@ let
           # https://tldr.fail/
           substituteInPlace go.mod \
             --replace-quiet 'godebug tlskyber=0' 'godebug tlsmlkem=0'
-
+        '';
+        postConfigure = ''
           # speakeasy hardcodes /bin/stty https://github.com/bgentry/speakeasy/issues/22
           substituteInPlace vendor/github.com/bgentry/speakeasy/speakeasy_unix.go \
             --replace-fail "/bin/stty" "${coreutils}/bin/stty"
