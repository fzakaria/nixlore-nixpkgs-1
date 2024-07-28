From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warnUndeclaredOptions warns about packageOverrides
Date: Sun, 28 Jul 2024 18:30:46 +0000
Message-ID: <330627.c2254604846@nixpkgs.nixlore.dev>
In-Reply-To: <330627@nixpkgs.nixlore.dev>
References: <330627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330627#issuecomment-2254604846
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess something like this should fix the issue?

```diff
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 67a9a60dbaea..372b0e5244df 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -162,6 +162,15 @@ let
         Whether to check that the `meta` attribute of derivations are correct during evaluation time.
       '';
     };
+
+    packageOverrides = mkOption {
+      type = types.functionTo (types.anything);
+      description = ''
+        Function taking set of packages and returning transformed set of packages.
+
+        See [Modify packages via packageOverrides](https://nixos.org/manual/nixpkgs/unstable/#sec-modify-via-packageOverrides).
+      '';
+    };
   };
 
 in {
```
