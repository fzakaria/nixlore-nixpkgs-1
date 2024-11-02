From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allmark: fix build
Date: Sat, 02 Nov 2024 23:04:27 +0000
Message-ID: <352579.r2411748634@nixpkgs.nixlore.dev>
In-Reply-To: <352579@nixpkgs.nixlore.dev>
References: <352579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352579#pullrequestreview-2411748634
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Here the actual build errors:
```
common/config/config.go:22:2: cannot find module providing package github.com/abbot/go-http-auth: import lookup disabled by -mod=vendor
common/config/config.go:23:2: cannot find module providing package github.com/mitchellh/go-homedir: import lookup disabled by -mod=vendor
dataaccess/filesystem/watcher.go:11:2: cannot find module providing package github.com/andreaskoch/go-fswatch: import lookup disabled by -mod=vendor
services/imageconversion/resizer.go:9:2: cannot find module providing package github.com/nfnt/resize: import lookup disabled by -mod=vendor
services/converter/markdowntohtml/postprocessor/emoji.go:8:2: cannot find module providing package github.com/kyokomi/emoji: import lookup disabled by -mod=vendor
services/converter/markdowntohtml/markdowntohtml.go:14:2: cannot find module providing package github.com/russross/blackfriday: import lookup disabled by -mod=vendor
web/orchestrator/search/fulltextindex.go:11:2: cannot find module providing package github.com/andreaskoch/fulltext: import lookup disabled by -mod=vendor
web/orchestrator/search/fulltextindex.go:12:2: cannot find module providing package github.com/spf13/afero: import lookup disabled by -mod=vendor
web/handlers/update/connection.go:10:2: cannot find module providing package golang.org/x/net/websocket: import lookup disabled by -mod=vendor
web/handlers/compression.go:4:2: cannot find module providing package github.com/gorilla/handlers: import lookup disabled by -mod=vendor
web/server/server.go:23:2: cannot find module providing package github.com/gorilla/mux: import lookup disabled by -mod=vendor
web/server/server.go:24:2: cannot find module providing package github.com/skratchdot/open-golang/open: import lookup disabled by -mod=vendor
```
It would help the review if you provide more than just "fix build" ;)

As suggested in #353186 switching to go 1.22 with `buildGo122Module` would be a simpler fix in the short term.

I saw @urandom2 created andreaskoch/allmark#37 and his PR commits could be used instead of `postPatch` and your own `0001-Add-go.mod-go.sum-remove-vendor.patch` (how did you create it?).

I tested using the PR 37 commits locally and it works too. Patch:
```patch
diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
index 1fcdfce5f6bd..72b9a54276df 100644
--- a/pkgs/by-name/al/allmark/package.nix
+++ b/pkgs/by-name/al/allmark/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 buildGoModule rec {
@@ -15,11 +16,22 @@ buildGoModule rec {
     hash = "sha256-JfNn/e+cSq1pkeXs7A2dMsyhwOnh7x2bwm6dv6NOjLU=";
   };
 
-  postPatch = ''
-    go mod init github.com/andreaskoch/allmark
-  '';
+  patches = [
+    # add go module
+    (fetchpatch {
+      url = "https://github.com/andreaskoch/allmark/pull/37/commits/168fa0a194a9cdc15ba22cae154402bf8939168c.patch";
+      hash = "sha256-PyJgkRFNg91RnLEezmaS9u+4D8AD1g2g3OJs+AhKms0=";
+    })
+    # replace vendor directory with go.mod and go.sum
+    (fetchpatch {
+      url = "https://github.com/andreaskoch/allmark/pull/37/commits/5e26a550abaed18d00b88677d6def15c5d84ce05.patch";
+      includes = [ "go.mod" "go.sum" ];
+      hash = "sha256-E2fTWkJzgDAtlqVJooIkX06lc+pw8GiGmCq+5Vd64UA=";
+    })
+  ];
 
-  vendorHash = null;
+  deleteVendor = true;
+  vendorHash = "sha256-32MDPl+8lfUqyhG0rjZhpGMJzgIvb2E0xOTQ6wDKJto=";
 
   postInstall = ''
     mv $out/bin/{cli,allmark}
```
But not sure what's best :man_shrugging:
