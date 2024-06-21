From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 14:05:39 +0000
Message-ID: <318647.c2182823042@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2182823042
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now the changes I've made are the following:

```patch
diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 5162cc9d396a..ddf9cb63920f 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -38,7 +38,7 @@ buildDotnetModule rec {
 
   dotnetBuildFlags = [
     # Tell the app it is a distro package; affects wording in update prompts
-    "--property:INSTALLATION_METHOD_PACKAGE_MANAGER=1"
+    "--property:DefineConstants=INSTALLATION_METHOD_PACKAGE_MANAGER"
 
     # Don't include upstream's 7zz binary; we use the nixpkgs version
     "--property:NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1"
@@ -49,7 +49,7 @@ buildDotnetModule rec {
   ];
 
   makeWrapperArgs = [
-    "--set APPIMAGE $out/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
+    "--set APPIMAGE ${placeholder "out"}/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
   ];
 
   propagatedBuildInputs = [ (_7zz.override { inherit enableUnfree; }) ];
```

still trying to get the UI to work but unable to.
