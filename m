From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Tue, 15 Apr 2025 14:19:25 +0000
Message-ID: <378332.c2805361145@nixpkgs.nixlore.dev>
In-Reply-To: <378332@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#issuecomment-2805361145
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get it all building against net8 using:

```
diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 6fc9a991f65b..d77a05a479ac 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -26,6 +26,16 @@ buildDotnetModule rec {
   projectFile = "NAPS2.App.Gtk/NAPS2.App.Gtk.csproj";
   nugetDeps = ./deps.json;
 
+  postPatch = ''
+    substituteInPlace NAPS2.Images.Gtk/NAPS2.Images.Gtk.csproj \
+      --replace-fail TargetFramework TargetFrameworks \
+  '';
+
+  dotnetFlags = [
+    "-p:TargetFrameworks=net8"
+    "-p:EnablePreviewFeatures=true"
+  ];
+
   executables = [ "naps2" ];
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
```

It's pretty hacky, but it may work (I haven't tested the output).  If you fetch with this patch, all the old target framework packages should get removed from deps.json.

The reason for the `TargetFramework` -> `TargetFrameworks` is that the former cannot be overridden in a dependent project by msbuild flags.

It would be better to restore for only the target framework required by the build, but I haven't found a way to do that with `dotnet restore`.  Also, when you pass `--runtime x` to restore, it restores the runtime for all target frameworks in dependent projects.  I think a cleaner solution will require changes to the dotnet infrastructure.
