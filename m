From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: build Pulumi with Go 1.22
Date: Sat, 14 Dec 2024 01:39:41 +0000
Message-ID: <363539.c2542627835@nixpkgs.nixlore.dev>
In-Reply-To: <363539@nixpkgs.nixlore.dev>
References: <363539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363539#issuecomment-2542627835
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile I think this fixes building the `pulumi` package for me:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50d5b88a4560..71bf88085ad2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4866,6 +4866,10 @@ with pkgs;
 
   pulumi-bin = callPackage ../tools/admin/pulumi-bin { };
 
+  pulumi = callPackage ../by-name/pu/pulumi/package.nix {
+    buildGoModule = buildGo122Module;
+  };
+
   patch = gnupatch;
 
   patchance = python3Packages.callPackage ../applications/audio/patchance { };
```

but I haven't been able to test the actual functionality yet because I also need to try the workaround for #351751
