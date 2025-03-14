From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Fri, 14 Mar 2025 03:31:33 +0000
Message-ID: <387727.rc1994646907@nixpkgs.nixlore.dev>
In-Reply-To: <387727.rc1986305863@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.rc1986305863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1994646907
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -277,6 +282,14 @@ let
> [...]
> +        # some version of this flag is required in all cross configurations
> +        # since it cannot be automatically detected
> +        ++
> +          lib.optionals
> +            ((!stdenv'.hostPlatform.isDarwin) && (!(stdenv'.buildPlatform.canExecute stdenv.hostPlatform)))
> +            [
> +              "LDFLAGS_EX_BE=-Wl,--export-dynamic"
> +            ]

okay, something really really weird is going on. I can't reproduce your results with current staging (ac65f8db981dba7611ac54b03bd1f60a72a2b748) and the following patch applied:

```diff
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index ca157411536e..6aaf4fb76f7e 100644                                                      
--- a/pkgs/servers/sql/postgresql/generic.nix                                                
+++ b/pkgs/servers/sql/postgresql/generic.nix                                                
@@ -19,6 +19,7 @@ let                                                                        
                                                                                             
       # runtime dependencies                                                                
       darwin,                                                                               
+      freebsd,                                                                              
       glibc,                                                                                
       libuuid,                                                                              
       libxml2,                                                                              
@@ -265,7 +266,7 @@ let                                                                      
           "--with-system-tzdata=${tzdata}/share/zoneinfo"                                   
           "--enable-debug"                                                                  
           (lib.optionalString systemdSupport "--with-systemd")                              
-          "--with-uuid=e2fs"                                                                
+          (if stdenv.hostPlatform.isFreeBSD then "--with-uuid=bsd" else "--with-uuid=e2fs") 
         ]                                                                                   
         ++ lib.optionals lz4Enabled [ "--with-lz4" ]                                        
         ++ lib.optionals zstdEnabled [ "--with-zstd" ]                                      
@@ -304,7 +305,7 @@ let                                                                      
                                                                                             
           (replaceVars ./patches/locale-binary-path.patch {                                 
             locale = "${                                                                    
-              if stdenv.hostPlatform.isDarwin then darwin.adv_cmds else lib.getBin stdenv.cc.libc
+              if stdenv.hostPlatform.isDarwin then darwin.adv_cmds else if stdenv.hostPlatform.isFreeBSD then freebsd.locale else lib.getBin stdenv.cc.libc
             }/bin/locale";                                                                  
           })                                                                                
         ]
```

```
nm /nix/store/qacy837wb0d5a0kjq2n3f6qwpr7sg3xz-postgresql-x86_64-unknown-freebsd-17.4/bin/postgres | grep lowerstr
0000000000a064d0 t lowerstr_with_len
```

(lowerstr_with_len is NOT the symbol we're looking for)

I'm compiling from x86_64-linux, with sandbox. Not sure what else could nail down this issue.
