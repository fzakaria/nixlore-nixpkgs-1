From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Wed, 12 Jun 2024 08:55:08 +0000
Message-ID: <315015.c2162470732@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2162470732
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error goes away if both `cffi` and `rpy2` are compiled with 
```
NIX_COMPILE_CFLAGS = "-O0";
NIX_HARDENING_ENABLE = "";
```
which makes me think there's some undefined behavior we were very lucky not to hit until now.
I've filed an issue upstream (rpy2/rpy2#1111), since I don't see any reason why this bug is Python 3.11-specific other than luck. For Sage purposes, I think the following should therefore be acceptable as a workaround while we wait for Sage 10.4 (I've checked that Sage tests pass):
```diff
diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
index 6624dcc36528..d03cec7e3ef1 100644
--- a/pkgs/applications/science/math/sage/default.nix
+++ b/pkgs/applications/science/math/sage/default.nix
@@ -29,6 +29,18 @@ let
       sage-setup = self.callPackage ./python-modules/sage-setup.nix {
         inherit sage-src;
       };
+
+      # there is some miscompilation happening with -O1, and the fortify hardening requires -O1.
+      # TODO: remove when sage migrates to Python 3.12, since affects 3.11 only for some reason.
+      cffi = super.cffi.overrideAttrs (old: {
+        env.NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -O0";
+        hardeningDisable = [ "fortify" ];
+      });
+
+      rpy2 = super.rpy2.overrideAttrs (old: {
+        env.NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -O0";
+        hardeningDisable = [ "fortify" ];
+      });
     });
   };
```

A workaround which doesn't require changing `cffi` compile flags is setting the `RPY2_CFFI_MODE="ABI"` environment flag, and I would prefer this latter option if you can get it to work. It might be enough to set the flag at `rpy2` build time, but I haven't tested it because some extra work is needed to make the tests find `libR.so`.

Either way, I'll soon investigate upgrading Sage to 10.4beta9, even if just to get a head start at upgrading to rc0.
