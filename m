From: "Morgan Lokhorst" <chaos95@chaos95.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] poetry: Remove superfluous darwin.ps nativeCheckInput
Date: Wed, 22 Jan 2025 21:28:55 +0000
Message-ID: <375938.patch.d26ce0aaa662@nixpkgs.nixlore.dev>
In-Reply-To: <375938@nixpkgs.nixlore.dev>
References: <375938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375938/commits/d26ce0aaa662c49242159f7c7e992a7f2f501a59
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/unwrapped.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index ba26b7d54be0..f3146cea2e61 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -32,7 +32,6 @@
   httpretty,
   pytest-mock,
   pytest-xdist,
-  darwin,
 }:
 
 buildPythonPackage rec {
@@ -110,17 +109,13 @@ buildPythonPackage rec {
       --zsh <($out/bin/poetry completions zsh) \
   '';
 
-  nativeCheckInputs =
-    [
-      deepdiff
-      pytestCheckHook
-      httpretty
-      pytest-mock
-      pytest-xdist
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.ps
-    ];
+  nativeCheckInputs = [
+    deepdiff
+    pytestCheckHook
+    httpretty
+    pytest-mock
+    pytest-xdist
+  ];
 
   preCheck = (
     ''
