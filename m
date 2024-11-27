From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] hello-go: fix longDescription (GOOS and GOARCH specification)
Date: Wed, 27 Nov 2024 18:26:38 +0000
Message-ID: <359641.patch.cf563cf103fb@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641/commits/cf563cf103fb955807c0e19980e0356c144c8ed6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e53afdda6e01c4886d58e86c2f84bcccacf4a744.
---
 pkgs/by-name/he/hello-go/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hello-go/package.nix b/pkgs/by-name/he/hello-go/package.nix
index f2391256e402..68285ff149bc 100644
--- a/pkgs/by-name/he/hello-go/package.nix
+++ b/pkgs/by-name/he/hello-go/package.nix
@@ -28,10 +28,12 @@ buildGoModule {
       Specify target platform by setting GOOS and GOARCH:
 
       ```nix
-      hello-go.overrideAttrs {
-        GOOS = "linux";
-        GOARCH = "arm64";
-      }
+      hello-go.overrideAttrs (previousAttrs: {
+        env = previousAttrs.env or { } // {
+          GOOS = "linux";
+          GOARCH = "arm64";
+        };
+      })
       ```
 
       See https://pkg.go.dev/internal/platform#pkg-variables for a list
