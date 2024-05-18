From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pytest-httpbin: disable failing test
Date: Sat, 18 May 2024 11:32:41 +0000
Message-ID: <312642.patch.eee3b06d83d2@nixpkgs.nixlore.dev>
In-Reply-To: <312642@nixpkgs.nixlore.dev>
References: <312642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312642/commits/eee3b06d83d2089b665a7d1a2e5e40e29dfd19da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-httpbin/default.nix | 2 ++
 pkgs/development/python-modules/raincloudy/default.nix     | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-httpbin/default.nix b/pkgs/development/python-modules/pytest-httpbin/default.nix
index f56c4b8b27cd..8d7f98c78ffe 100644
--- a/pkgs/development/python-modules/pytest-httpbin/default.nix
+++ b/pkgs/development/python-modules/pytest-httpbin/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
   disabledTests = [
     # incompatible with flask 2.3
     "test_redirect_location_is_https_for_secure_server"
+    # Timeout on Hydra
+    "test_dont_crash_on_handshake_timeout"
   ];
 
   __darwinAllowLocalNetworking = true;
diff --git a/pkgs/development/python-modules/raincloudy/default.nix b/pkgs/development/python-modules/raincloudy/default.nix
index 0f82c5024bd9..5db3430efb3d 100644
--- a/pkgs/development/python-modules/raincloudy/default.nix
+++ b/pkgs/development/python-modules/raincloudy/default.nix
@@ -82,5 +82,3 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ fab ];
   };
 }
-    # Timeout
-    "test_dont_crash_on_handshake_timeout"
\ No newline at end of file
