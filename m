From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Mon, 25 Nov 2024 00:50:26 +0000
Message-ID: <357774.rc1855648809@nixpkgs.nixlore.dev>
In-Reply-To: <357774.rc1855572739@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.rc1855572739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1855648809
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7194,17 +7194,29 @@ with self; {
> [...]
> +      TestDeep
> +      TestDistManifest
> +      TestPod
> +      pkgs.libmysqlconnectorcpp
> +      pkgs.libxcrypt
> +      pkgs.openssl
> +      pkgs.zstd
> +    ];

assuming the `DBDMariaDB` perl package works, I agree. the diff is pretty straightforward.

```diff
diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index a178e1fa28e4..921510a07f91 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -26,7 +26,7 @@ let
 
     libExt = stdenv.hostPlatform.extensions.sharedLibrary;
 
-    mytopEnv = buildPackages.perl.withPackages (p: with p; [ DBDmysql DBI TermReadKey ]);
+    mytopEnv = buildPackages.perl.withPackages (p: with p; [ DBDMariaDB DBI TermReadKey ]);
 
     common = rec { # attributes common to both builds
       inherit version;
```
