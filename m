From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caligula: mark darwin as no longer broken
Date: Fri, 21 Jun 2024 11:06:43 +0000
Message-ID: <321426.c2182538203@nixpkgs.nixlore.dev>
In-Reply-To: <321426@nixpkgs.nixlore.dev>
References: <321426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321426#issuecomment-2182538203
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/ca/caligula/package.nix b/pkgs/by-name/ca/caligula/package.nix
index 8deb9c61a113..46bd86607063 100644
--- a/pkgs/by-name/ca/caligula/package.nix
+++ b/pkgs/by-name/ca/caligula/package.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, llvmPackages
 , stdenv
 , darwin
 }:
@@ -18,6 +19,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ma7JVbWSiKfkCXCDwA8DFm2+KPrWR+8nSdgGSqehNg8=";
 
+  env = {
+    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+  };
+
   buildInputs = lib.optionals stdenv.isDarwin (
     with darwin.apple_sdk.frameworks; [
       Cocoa
```
It seems like this diff resolves the issue
```
Input file: 2024-03-15-raspios-bookworm-arm64.img
Detected compression format: no compression
> Is this okay? Yes
> What is the file's hash? skip
? Select target disk
  <Refresh devices>
> <Show all disks, removable or not>
[Only displaying removable disks.]
Operation was interrupted by the user
```
I don't have any removable devices at the moment to test this, but I would imagine everything is working if I can get this far.
