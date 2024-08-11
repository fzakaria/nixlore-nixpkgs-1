From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.reflex: init at 0.5.9
Date: Sun, 11 Aug 2024 02:06:26 +0000
Message-ID: <333337.c2282352314@nixpkgs.nixlore.dev>
In-Reply-To: <333337@nixpkgs.nixlore.dev>
References: <333337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333337#issuecomment-2282352314
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The errors seem to be caused by darwin sandbox.

this maybe?

```patch
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -120,10 +120,15 @@ buildPythonPackage rec {
     "test_potentially_dirty_substates"
     # flaky, KeyError: 'reflex___state____state'
     "test_preprocess"
+    # flaky, depends on test order
+    "test_ensuring_pk"
   ];
   disabledTestPaths = [
     "benchmarks/"
     "integration/"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # sandbox issues
+    "tests/sqla/test_sync_engine.py"
   ];
 
   pythonImportsCheck = [ "reflex" ];
```

btw, which fork do you use to post gists of the logs?
