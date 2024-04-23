From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Tue, 23 Apr 2024 21:05:06 +0000
Message-ID: <306341.c2073442569@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2073442569
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also another failing test command. Will look into that one as well.

needs

```diff
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 8b9ee46ff5d3..abd37224ba14 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -152,7 +152,7 @@ let
         )
         server.succeed(
             "su -l forgejo -c 'GITEA_WORK_DIR=/var/lib/forgejo gitea admin user create "
-            + "--username test --password totallysafe --email test@localhost'"
+            + "--username test --password totallysafe --email test@localhost --must-change-password=false'"
         )
 
         api_token = server.succeed(
```

`--must-change-password=false` vs `--must-change-password false` is a bit funky, so please make sure to include the `=` for now.

```
❯ nix-build -A forgejo.tests
/nix/store/z08gbnc17v8qkd3syq9iv4013dndh7lk-vm-test-run-forgejo-mysql
/nix/store/aa0h61x1bvml144x1wd66y0s2yrivqgn-vm-test-run-forgejo-postgres
/nix/store/0rzrzak49zk4wycc231vf81zr7sbqqx8-vm-test-run-forgejo-sqlite3
```
