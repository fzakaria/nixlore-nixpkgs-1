From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] you-have-mail-cli: use cargoDepsCopy shell variable
Date: Mon, 24 Mar 2025 21:46:24 +0000
Message-ID: <392881.patch.9771813b8404@nixpkgs.nixlore.dev>
In-Reply-To: <392881@nixpkgs.nixlore.dev>
References: <392881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392881/commits/9771813b8404136c42452b7305f9f292d60f22db
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8bc679a6e13cdba706bb2c649ddbc9eb2ba63900)
---
 pkgs/by-name/yo/you-have-mail-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/you-have-mail-cli/package.nix b/pkgs/by-name/yo/you-have-mail-cli/package.nix
index bab211d788df..1a8f6a7c207a 100644
--- a/pkgs/by-name/yo/you-have-mail-cli/package.nix
+++ b/pkgs/by-name/yo/you-have-mail-cli/package.nix
@@ -23,11 +23,11 @@ rustPlatform.buildRustPackage {
   ];
 
   goSrpVersion = "0.1.5";
-  configurePhase = ''
+  postPatch = ''
     export GOCACHE=$TMPDIR/go-cache
     export GOPATH="$TMPDIR/go"
     export GOPROXY=off
-    cp -r --reflink=auto $goModules ../cargo-vendor-dir/go-srp-$goSrpVersion/go/vendor
+    cp -r --reflink=auto "$goModules" "$cargoDepsCopy/go-srp-$goSrpVersion/go/vendor"
   '';
 
   goModules =
