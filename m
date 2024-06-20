From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 17:26:00 +0000
Message-ID: <318647.c2181189269@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2181189269
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 and @MattSturgeon I've gotten it to work by making the following changes, if you could review it to see if it is and works as expected:
```patch
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 8ccc2ad3de5e..e5a688a33b4a 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -27,7 +27,7 @@ buildDotnetModule rec {
     hash = "sha256-NQUHvMGFeexy/EYvEwZrXUHAAuBqA3fyGm7FYjXTq6s=";
   };
 
-  projectFile = "NexusMods.App.sln";
+  projectFile = "src/NexusMods.App/NexusMods.App.csproj";
 
   nativeBuildInputs = [ copyDesktopItems ];
 
@@ -36,13 +36,6 @@ buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
-  preConfigure = ''
-    substituteInPlace Directory.Build.props \
-      --replace-fail '</PropertyGroup>' '<ErrorOnDuplicatePublishOutputFiles>false</ErrorOnDuplicatePublishOutputFiles></PropertyGroup>'
-  '';
-
-  selfContainedBuild = true;
-
   dotnetBuildFlags = [
     # Tell the app it is a distro package; affects wording in update prompts
     "--property:INSTALLATION_METHOD_PACKAGE_MANAGER=1"
@@ -53,8 +46,6 @@ buildDotnetModule rec {
     # From https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.2/src/NexusMods.App/app.pupnet.conf#L39
     "--property:Version=${version}"
     "--property:TieredCompilation=true"
-    "--property:PublishReadyToRun=true"
-    "--property:PublishSingleFile=true"
   ];
 
   makeWrapperArgs = [
```
