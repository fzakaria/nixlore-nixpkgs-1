From: "Morgan Lokhorst" <chaos95@chaos95.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetry: Remove superfluous darwin.ps nativeCheckInput
Date: Thu, 30 Jan 2025 02:19:59 +0000
Message-ID: <377874.patch.48493f8a5f41@nixpkgs.nixlore.dev>
In-Reply-To: <377874@nixpkgs.nixlore.dev>
References: <377874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377874/commits/48493f8a5f41a437f2131ec27a2ecea71dfd2438
X-GitHub-Login: chaos95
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
