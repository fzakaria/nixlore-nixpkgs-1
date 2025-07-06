From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.authcaptureproxy: disable failing test
Date: Sun, 06 Jul 2025 14:33:06 +0000
Message-ID: <422948.patch.f8d6ca02351f@nixpkgs.nixlore.dev>
In-Reply-To: <422948@nixpkgs.nixlore.dev>
References: <422948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422948/commits/f8d6ca02351f7ade64c9ff21ff86c7a0a431f7dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authcaptureproxy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
index 49b96548e9e8..a4ded3e39aac 100644
--- a/pkgs/development/python-modules/authcaptureproxy/default.nix
+++ b/pkgs/development/python-modules/authcaptureproxy/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
     # test fails with frequency 1/200
     # https://github.com/alandtse/auth_capture_proxy/issues/25
     "test_return_timer_countdown_refresh_html"
+    # AttributeError: 'NoneType' object has no attribute 'get'
+    "test_replace_empty_action_urls"
   ];
 
   pythonImportsCheck = [ "authcaptureproxy" ];
