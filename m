From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtModule: support finalAttrs
Date: Thu, 31 Oct 2024 20:01:23 +0000
Message-ID: <352466.rc1825099486@nixpkgs.nixlore.dev>
In-Reply-To: <352466.rc1823758871@nixpkgs.nixlore.dev>
References: <352466@nixpkgs.nixlore.dev> <352466.rc1823758871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352466#discussion_r1825099486
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -257,6 +258,13 @@ stdenv.mkDerivation rec {
>  
>    dontWrapQtApps = true;
>  
> +  passthru = {
> +    plugins = runCommand "${finalAttrs.finalPackage.name}-only-plugins" { } ''
> +      mkdir -p "$out/lib/qt-6/plugins"
> +      ln -s "${finalAttrs.finalPackage}/lib/qt-6/plugins" "$out/lib/qt-6/plugins"

> > Maybe we can just fix splitting $dev properly, and then have the hooks only propagate $out?
>
> Only if there's a way to make the qt generated cmake files happy, last time I tried they blew up fantastically.

We used to patch cmake with for this purpose:
```diff
commit 16a7c7b31cef945a9e66e07283ed45cb8ff8e216 (HEAD -> nixpkgs)
Author: Nick Cao <nickcao@nichi.co>
Date:   Tue Apr 11 23:44:15 2023 +0800

    cmake always export install file with absolute path

diff --git a/Source/cmExportInstallFileGenerator.cxx b/Source/cmExportInstallFileGenerator.cxx
index 195737b9fc..8d7d37e6a5 100644
--- a/Source/cmExportInstallFileGenerator.cxx
+++ b/Source/cmExportInstallFileGenerator.cxx
@@ -203,7 +203,7 @@ void cmExportInstallFileGenerator::GenerateImportPrefix(std::ostream& os)
     this->IEGen->GetLocalGenerator()->GetMakefile()->GetSafeDefinition(
       "CMAKE_INSTALL_PREFIX");
   std::string const& expDest = this->IEGen->GetDestination();
-  if (cmSystemTools::FileIsFullPath(expDest)) {
+  if (true) {
     // The export file is being installed to an absolute path so the
     // package is not relocatable.  Use the configured install prefix.
     /* clang-format off */
```
