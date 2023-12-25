From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in postgresql_jit on aarch64-darwin
Date: Mon, 25 Dec 2023 11:27:39 +0000
Message-ID: <276481.c1868939443@nixpkgs.nixlore.dev>
In-Reply-To: <276481@nixpkgs.nixlore.dev>
References: <276481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276481#issuecomment-1868939443
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to reproduce this with the following, modified VM test:

```diff
diff --git a/nixos/tests/postgresql-jit.nix b/nixos/tests/postgresql-jit.nix
index baf26b8da2b3..672af1891d1e 100644
--- a/nixos/tests/postgresql-jit.nix
+++ b/nixos/tests/postgresql-jit.nix
@@ -41,6 +41,13 @@ let
           assert "JIT:" in output
           assert "jit result = 15" in output
 
+      with subtest("select pg_jit_available()"):
+          machine.succeed(
+              "cat ${pkgs.writeText "test.sql" ''
+                SELECT pg_jit_available();
+              ''} | sudo -u postgres psql >&2"
+          )
+
       machine.shutdown()
     '';
   };
```

Unfortunately with no luck. Can you reproduce the problem with this modification (should be `nix-build nixos/tests/postgresql-jit.nix --argstr system aarch64-linux` after the patch got applied)?

Also since I seem to have no way to obtain that by myself, can you share the backtrace that lead to the segfault?
