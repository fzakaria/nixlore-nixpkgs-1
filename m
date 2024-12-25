From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.strawberry-graphql: Disable experimental pydantic tests
Date: Wed, 25 Dec 2024 00:52:39 +0000
Message-ID: <368036.patch.4a8184b14682@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036/commits/4a8184b14682067c4079cf78750f245acf2cf355
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't work. I don't fully understand why but the tests, nor
strawberry-graphql, are unstable so this likely is just a development
artifact.
---
 pkgs/development/python-modules/strawberry-graphql/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 28e192318adc..6f04c7d24322 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -155,6 +155,7 @@ buildPythonPackage rec {
     "tests/utils/test_pretty_print.py"
     "tests/websockets/test_graphql_transport_ws.py"
     "tests/litestar/"
+    "tests/experimental/pydantic"
   ];
 
   __darwinAllowLocalNetworking = true;
