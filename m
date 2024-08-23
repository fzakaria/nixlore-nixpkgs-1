From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Fri, 23 Aug 2024 17:34:01 +0000
Message-ID: <336611.rc1729308560@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727969527@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727969527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1729308560
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/wiseunpacker/default.nix b/pkgs/tools/archivers/wiseunpacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-APbfo2D/p733AwNNByu5MvC9LA8WW4mAzq6t2w/YNrs=";
> +  };
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  dotnetInstallFlags = [ "-f net8.0" ];

I just tried it, and I was able to fetch-deps without errors.  It failed during publish without `-f`, but I found that you can do: `-p:TargetFramework=net8.0` (singular), and it makes publish happy:

```
diff --git a/pkgs/by-name/wi/wiseunpacker/package.nix b/pkgs/by-name/wi/wiseunpacker/package.nix
index ef0584fe3463..f5d42fa68f9f 100644
--- a/pkgs/by-name/wi/wiseunpacker/package.nix
+++ b/pkgs/by-name/wi/wiseunpacker/package.nix
@@ -21,7 +21,7 @@ buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
-  dotnetInstallFlags = [ "-f net8.0" ];
+  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
 
   # Rename to something sensible
   postFixup = ''
```

This also removes almost all of the dependencies, including the one with the uri escaped paths.
