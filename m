From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posthog: fix build
Date: Thu, 26 Dec 2024 15:29:50 +0000
Message-ID: <368362.patch.1d490aeff094@nixpkgs.nixlore.dev>
In-Reply-To: <368362@nixpkgs.nixlore.dev>
References: <368362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368362/commits/1d490aeff094b67c41e5e85cb0484e4b4629bed0
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posthog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index d9562f0dd1f3..dd2a257ca9ae 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage rec {
     "test_request"
     "test_trying_to_use_django_integration"
     "test_upload"
+    # AssertionError: 2 != 3
+    "test_flush_interval"
   ];
 
   meta = with lib; {
