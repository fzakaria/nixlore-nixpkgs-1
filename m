From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv/freebsd: fixes from staging
Date: Sun, 21 Dec 2025 05:10:01 +0000
Message-ID: <415174.c3678463707@nixpkgs.nixlore.dev>
In-Reply-To: <415174@nixpkgs.nixlore.dev>
References: <415174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415174#issuecomment-3678463707
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please test this diff? I've found it fixes the infinite recursion but I don't know if it has other knock-on effects (for example, introducing dependencies in the final stdenv on the bootstrap tools)

```diff
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index db991403ece0..6f19db02f373 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -589,7 +589,10 @@ in
       __bootstrapArchive = bootstrapArchive;
       fetchurl = prevStage.fetchurlReal;
       freebsd = super.freebsd.overrideScope (
-        self': super': { localesPrev = prevStage.freebsd.localesReal; }
+        self': super': {
+          localesPrev = prevStage.freebsd.localesReal;
+          libc = prevStage.freebsd.libc;
+        }
       );
     };
   })
```
