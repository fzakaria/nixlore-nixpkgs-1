From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lego: 5.6.0 -> 5.10.1
Date: Fri, 11 Dec 2026 17:30:22 +0000
Message-ID: <600920.patch.79661db618f7@nixpkgs.nixlore.dev>
In-Reply-To: <600920@nixpkgs.nixlore.dev>
References: <600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600920/commits/79661db618f7d257181e0531182815abb9f95e20
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/go-acme/lego/releases/tag/v5.7.0
https://github.com/go-acme/lego/releases/tag/v5.8.0
https://github.com/go-acme/lego/releases/tag/v5.8.1
https://github.com/go-acme/lego/releases/tag/v5.8.2
https://github.com/go-acme/lego/releases/tag/v5.9.0
https://github.com/go-acme/lego/releases/tag/v5.10.0
https://github.com/go-acme/lego/releases/tag/v5.10.1

https://github.com/go-acme/lego/compare/v5.6.0...v5.10.1
---
 pkgs/by-name/le/lego/package.nix              | 11 ++++--
 .../le/lego/skip-nil-http-response.patch      | 35 +++++++++++++++++++
 2 files changed, 43 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/le/lego/skip-nil-http-response.patch

diff --git a/pkgs/by-name/le/lego/package.nix b/pkgs/by-name/le/lego/package.nix
index f1c0eda67785..e6afcaa5c4d8 100644
--- a/pkgs/by-name/le/lego/package.nix
+++ b/pkgs/by-name/le/lego/package.nix
@@ -7,16 +7,21 @@
 
 buildGoModule (finalAttrs: {
   pname = "lego";
-  version = "5.6.0";
+  version = "5.10.1";
 
   src = fetchFromGitHub {
     owner = "go-acme";
     repo = "lego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YC6rrsRjlKYllv60mWFMlTNp8OgPGDA4Wi9/ALknkRg=";
+    hash = "sha256-Kf+O+35Nir1erSUJQxGrajJpQzEXRZLX4Z4cmHfsxHM=";
   };
 
-  vendorHash = "sha256-S7aJVA1YvgUB9q+hCuwQCOFdDrNI/uQ3v5n6uiHIT/4=";
+  patches = [
+    # https://github.com/go-acme/lego/issues/3490
+    ./skip-nil-http-response.patch
+  ];
+
+  vendorHash = "sha256-UdFPKwRd5nBJ8TS3EnDdPA6YGhHdAFznUyAcxgc5NUc=";
 
   doCheck = false;
 
diff --git a/pkgs/by-name/le/lego/skip-nil-http-response.patch b/pkgs/by-name/le/lego/skip-nil-http-response.patch
new file mode 100644
index 000000000000..78c5706b15c9
--- /dev/null
+++ b/pkgs/by-name/le/lego/skip-nil-http-response.patch
@@ -0,0 +1,35 @@
+From 144b6d765c8c042774a26daf9c2c9314f12452c4 Mon Sep 17 00:00:00 2001
+From: Fernandez Ludovic <ldez@users.noreply.github.com>
+Date: Fri, 11 Dec 2026 23:14:49 +0100
+Subject: [PATCH 1/3] fix: skip nil HTTP response
+
+---
+ cmd/internal/retryable.go | 12 +++++++++---
+ 1 file changed, 9 insertions(+), 3 deletions(-)
+
+diff --git a/cmd/internal/retryable.go b/cmd/internal/retryable.go
+index ab272f7693d..0ea404ebbcd 100644
+--- a/cmd/internal/retryable.go
++++ b/cmd/internal/retryable.go
+@@ -27,11 +27,17 @@ func NewRetryableClient(client *http.Client) *http.Client {
+ }
+ 
+ func checkRetry(ctx context.Context, resp *http.Response, err error) (bool, error) {
+-	if resp.Request.Method == http.MethodPost || resp.StatusCode/100 == 2 {
+-		return false, nil
++	rt, policyErr := retryablehttp.ErrorPropagatedRetryPolicy(ctx, resp, err)
++
++	// That happens on a network error, DNS failure, connection refused, TLS error or timeout.
++	// It also happens when the context is canceled.
++	if resp == nil {
++		return rt, policyErr
+ 	}
+ 
+-	rt, policyErr := retryablehttp.ErrorPropagatedRetryPolicy(ctx, resp, err)
++	if resp.StatusCode/100 == 2 || resp.Request.Method == http.MethodPost {
++		return false, nil
++	}
+ 
+ 	errDetails := problems.ParseDetails(resp.Request, resp)
+ 
+
