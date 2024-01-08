From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix build with libxml2 2.12
Date: Mon, 08 Jan 2024 11:25:05 +0000
Message-ID: <279418.c1880820175@nixpkgs.nixlore.dev>
In-Reply-To: <279418@nixpkgs.nixlore.dev>
References: <279418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279418#issuecomment-1880820175
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean keep using clang 15 by changing 

```
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27559,7 +27559,9 @@ with pkgs;

   mapproxy = callPackage ../servers/geospatial/mapproxy { };

-  mapserver = callPackage ../servers/geospatial/mapserver { };
+  mapserver = callPackage ../servers/geospatial/mapserver {
+    stdenv = if stdenv.isDarwin then overrideLibcxx llvmPackages_15.stdenv else stdenv;
+  };
```

Sorry, I am not Darwin user.
