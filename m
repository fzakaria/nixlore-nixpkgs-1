From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.17.0 -> 0.17.3
Date: Mon, 04 Nov 2024 06:21:36 +0000
Message-ID: <352632.c2453903139@nixpkgs.nixlore.dev>
In-Reply-To: <352632@nixpkgs.nixlore.dev>
References: <352632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352632#issuecomment-2453903139
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the tests are now failing to create the admin user:

```
>>> machine.execute("/nix/store/2rkfnmlznhg6xb66clavz9yl355h6brw-gotosocial-0.17.1/bin/gotosocial --config-path /nix/store/dybnlrwkxba6d75kxdwqmhppb594kfpv-config.yml admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm")
machine # [   40.630040] postgres[978]: [978] LOG:  provided user name (gotosocial) and authenticated user name (root) do not match
machine # 2024/11/04 06:15:39 error executing command: error creating dbConn: postgres ping: failed to connect to `user=gotosocial database=gotosocial`: /run/postgresql/.s.PGSQL.5432 (/run/postgresql): server error: FATAL: Peer authentication failed for user "gotosocial" (SQLSTATE 28000)
machine # [   40.634190] postgres[978]: [978] FATAL:  Peer authentication failed for user "gotosocial"
machine # [   40.634768] postgres[978]: [978] DETAIL:  Connection matched file "/nix/store/vk59q60l877xxmw82v12lwkwlclp7z6v-pg_hba.conf" line 3: "local all all              peer"
```

Not sure what changed, but it looks like the root user now doesn't have local unix socket access to the gotosocial postgres database. I attempted to run the admin user create command as the `gotosocial` user, but that has some issues as well:

```
diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
index f9d28c2b8b99..64233768c72d 100644
--- a/nixos/tests/web-apps/gotosocial.nix
+++ b/nixos/tests/web-apps/gotosocial.nix
@@ -22,7 +22,7 @@

     # check user registration via cli
     machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^0$'")
-    machine.succeed("gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm")
+    machine.succeed("sudo su -s /run/current-system/sw/bin/sh -c 'gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm' gotosocial")
     machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'")
   '';
 }
```

A few options, if anyone has any thoughts / ideas:
1. Figure out how to grant `root` user permission to the local postgres database.
2. Figure out how to successfully run the admin user create commands as the `gotosocial` user.
3. Switch the tests to use sqlite instead of booting a postgres database.
4. Something else?
