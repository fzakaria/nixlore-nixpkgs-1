From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud with parameter "dbtableprefix"
Date: Tue, 18 Jun 2024 22:25:41 +0000
Message-ID: <320381.c2177190812@nixpkgs.nixlore.dev>
In-Reply-To: <320381@nixpkgs.nixlore.dev>
References: <320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320381#issuecomment-2177190812
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't expect that, but reproducible for me with mysql and

```diff
diff --git a/nixos/tests/nextcloud/with-mysql-and-memcached.nix b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
index 035a7fdcb0c8..502f8e16c344 100644
--- a/nixos/tests/nextcloud/with-mysql-and-memcached.nix
+++ b/nixos/tests/nextcloud/with-mysql-and-memcached.nix
@@ -31,6 +31,7 @@ in {
           dbtype = "mysql";
           # Don't inherit adminuser since "root" is supposed to be the default
           adminpassFile = "${pkgs.writeText "adminpass" adminpass}"; # Don't try this at home!
+          dbtableprefix = "nixos_";
         };
       };
 
```

wouldn't be surprised if postgresql has the same issue.

Incidentally, this is done by default for the sqlite test and it works fine there.

Will take a look ~tomorrowish, need some sleep now.
