From: "Miguel de la Cruz" <miguel@mcrx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mattermost: 8.1.4 -> 8.1.6
Date: Fri, 01 Dec 2023 17:19:57 +0000
Message-ID: <271489.patch.6f4478c35fb3@nixpkgs.nixlore.dev>
In-Reply-To: <271489@nixpkgs.nixlore.dev>
References: <271489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271489/commits/6f4478c35fb36b89402d70e1af4946987663616c
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 931cd3aef015fd9ae5bd6c72f3fac346195c8511)
---
 .../mattermost/0001-module-replace-public.patch    |  8 --------
 pkgs/servers/mattermost/default.nix                | 14 +++++---------
 2 files changed, 5 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/servers/mattermost/0001-module-replace-public.patch

diff --git a/pkgs/servers/mattermost/0001-module-replace-public.patch b/pkgs/servers/mattermost/0001-module-replace-public.patch
deleted file mode 100644
index 3f4effdccb81..000000000000
--- a/pkgs/servers/mattermost/0001-module-replace-public.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/go.mod
-+++ b/go.mod
-@@ -218,3 +217,5 @@ exclude (
- 	github.com/dyatlov/go-opengraph v0.0.0-20210112100619-dae8665a5b09
- 	github.com/willf/bitset v1.2.0
- )
-+
-+replace github.com/mattermost/mattermost/server/public => ./public
diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
index 6fd721124c96..60024800a151 100644
--- a/pkgs/servers/mattermost/default.nix
+++ b/pkgs/servers/mattermost/default.nix
@@ -8,23 +8,21 @@
 
 buildGoModule rec {
   pname = "mattermost";
-  version = "9.2.2";
+  version = "8.1.6";
 
   src = fetchFromGitHub {
     owner = "mattermost";
     repo = "mattermost";
     rev = "v${version}";
-    hash = "sha256-53L2F20vaLLxtQS3DP/u0ZxLtnXHmjfcOMbXd4i+A6Y=";
+    hash = "sha256-vJ5+ZiA7bOKvA2VMMIOkIEKz/XN/m/cQViJgKlyHUp0=";
   } + "/server";
 
   webapp = fetchurl {
     url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
-    hash = "sha256-/6SKqSXH8sW70rYt4MmABWNQP/JDAA1lxuvCJhqEoTI=";
+    hash = "sha256-crpX2creK2tbmIULWi3perRGtFWaKw9m8v7OCjBd1Fw=";
   };
 
-  vendorHash = "sha256-v8aKZyb4emrwuIgSBDgla5wzwyt6PVGakbXjB9JVaCk=";
-
-  patches = [ ./0001-module-replace-public.patch ];
+  vendorHash = "sha256-25nyneJ+ynM9WdnnLd4L3a720ecKdhJ1vyRG5lx2mgY=";
 
   subPackages = [ "cmd/mattermost" ];
 
@@ -35,12 +33,10 @@ buildGoModule rec {
     "-w"
     "-X github.com/mattermost/mattermost/server/public/model.Version=${version}"
     "-X github.com/mattermost/mattermost/server/public/model.BuildNumber=${version}-nixpkgs"
-    "-X github.com/mattermost/mattermost/server/public/model.BuildDate=n/a"
+    "-X github.com/mattermost/mattermost/server/public/model.BuildDate=1970-01-01"
     "-X github.com/mattermost/mattermost/server/public/model.BuildHash=v${version}"
     "-X github.com/mattermost/mattermost/server/public/model.BuildHashEnterprise=none"
     "-X github.com/mattermost/mattermost/server/public/model.BuildEnterpriseReady=false"
-    "-X github.com/mattermost/mattermost/server/public/model.MockCWS=false"
-    "-X github.com/mattermost/mattermost/server/public/model.MattermostGiphySdkKey="
   ];
 
   postInstall = ''
