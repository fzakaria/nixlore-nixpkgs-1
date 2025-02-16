From: "dweee" <dweee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_sigtop_0.12.0_=E2=86=92_0.18.0?=
Date: Sun, 16 Feb 2025 03:12:30 +0000
Message-ID: <382480.c2661213869@nixpkgs.nixlore.dev>
In-Reply-To: <382480@nixpkgs.nixlore.dev>
References: <382480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382480#issuecomment-2661213869
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to update it locally using the below diff, but I'm sure this is not the clean way of doing it (pkg-config was not available inside the env for the safesecrets submodule, and then it moaned about not having libsecret :o)
For more context, this jump in version helps out with newer created DBs in the Signal desktop app as it seems to use a format/key derivation that is not known about in the earlier version of sigtop. In my case, it helped recover some messages from a freshly lost phone and broken backups!

```diff
diff --git a/pkgs/by-name/si/sigtop/package.nix b/pkgs/by-name/si/sigtop/package.nix
index 0935e9900b36..6fbfe532c363 100644
--- a/pkgs/by-name/si/sigtop/package.nix
+++ b/pkgs/by-name/si/sigtop/package.nix
@@ -2,20 +2,25 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  pkg-config,
+  libsecret,
 }:
 
 buildGoModule rec {
   name = "sigtop";
-  version = "0.12.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "tbvdm";
     repo = "sigtop";
     rev = "v${version}";
-    sha256 = "sha256-qNcfnXQmccEnUFtaR3y79yFRZ5xHeOUQ6hEY9LZxm7w=";
+    sha256 = "sha256-wZdQq5u44AcZs2CWRQ92wih5WBzZFywt78+slVBYseg=";
   };
 
-  vendorHash = "sha256-IFF7zTrHHoEmPoHGOkTHrb7o+9D5PC8Q+MWHSR2EXog=";
+  vendorHash = "sha256-EWppsnZ/Ch7JjltkejOYKepZUfKNZY9+F7VbzjNCYNU=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libsecret ];
 
   makeFlags = [
     "PREFIX=\${out}"

```
