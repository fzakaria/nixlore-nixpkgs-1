From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rzls: init at 9.0.0-preview.25052.3
Date: Thu, 16 Jan 2025 13:41:07 +0000
Message-ID: <371569.rc1918577813@nixpkgs.nixlore.dev>
In-Reply-To: <371569.rc1913728664@nixpkgs.nixlore.dev>
References: <371569@nixpkgs.nixlore.dev> <371569.rc1913728664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371569#discussion_r1918577813
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rz/rzls/package.nix b/pkgs/by-name/rz/rzls/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "rzls";
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    sdk_9_0
> +    // {
> +      inherit
> +        (combinePackages [
> +          sdk_9_0

Actually I just tested it, and this does seem to work:

```patch
diff --git a/pkgs/by-name/rz/rzls/package.nix b/pkgs/by-name/rz/rzls/package.nix
index 11421fddce51..21611c709f80 100644
--- a/pkgs/by-name/rz/rzls/package.nix
+++ b/pkgs/by-name/rz/rzls/package.nix
@@ -9,10 +9,13 @@ let
   pname = "rzls";
   dotnet-sdk =
     with dotnetCorePackages;
-    (combinePackages [
-      sdk_9_0
-      sdk_8_0
-    ]);
+    sdk_9_0
+    // {
+      inherit (sdk_8_0)
+        packages
+        targetPackages
+        ;
+    };
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
 in
```

This would make it use sdk 9 with nuget packages from sdk 8.  The original PR had sdk 9 with nuget packages from 8+9.  The current PR has sdk 8+9 and nuget packages from both.
