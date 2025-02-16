From: "dave" <git@d.monke.fail>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_sigtop:_from_0.12.0_=E2=86=92_to_0.18.0?=
Date: Sun, 16 Feb 2025 10:31:56 +0000
Message-ID: <382530.patch.9e4a2fca3255@nixpkgs.nixlore.dev>
In-Reply-To: <382530@nixpkgs.nixlore.dev>
References: <382530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382530/commits/9e4a2fca3255cba88d9b351ab81da3e363862c94
X-GitHub-Login: dweee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various updates from upstream supporting newer version of Signal Desktop and key storage methods
---
 pkgs/by-name/si/sigtop/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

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
