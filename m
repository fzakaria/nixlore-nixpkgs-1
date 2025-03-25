From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.google-api-python-client: don't depend on oauth2client
Date: Tue, 25 Mar 2025 05:00:58 +0000
Message-ID: <392968.patch.5b96072b2bcf@nixpkgs.nixlore.dev>
In-Reply-To: <392968@nixpkgs.nixlore.dev>
References: <392968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392968/commits/5b96072b2bcfc026c562d5ea94311ee68a2e0933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency was removed in https://github.com/googleapis/google-api-python-client/pull/499.
Also see https://google-auth.readthedocs.io/en/latest/oauth2client-deprecation.html.
---
 .../python-modules/google-api-python-client/default.nix         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
index a076455e7a50..af7c4d31284c 100644
--- a/pkgs/development/python-modules/google-api-python-client/default.nix
+++ b/pkgs/development/python-modules/google-api-python-client/default.nix
@@ -7,7 +7,6 @@
   google-api-core,
   httplib2,
   uritemplate,
-  oauth2client,
   setuptools,
   pythonOlder,
 }:
@@ -33,7 +32,6 @@ buildPythonPackage rec {
     google-api-core
     httplib2
     uritemplate
-    oauth2client
   ];
 
   # No tests included in archive
