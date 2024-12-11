From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] tone: use versionCheckHook
Date: Wed, 11 Dec 2024 19:24:10 +0000
Message-ID: <364325.patch.dbffcefb667b@nixpkgs.nixlore.dev>
In-Reply-To: <364325@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325/commits/dbffcefb667bb345669081c305c5fe4f7f052dd0
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tone/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index 1a02395e5fdd..4b0f26d99076 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -4,6 +4,7 @@
   buildDotnetModule,
   ffmpeg-full,
   dotnetCorePackages,
+  versionCheckHook,
 }:
 
 buildDotnetModule rec {
@@ -29,6 +30,9 @@ buildDotnetModule rec {
   dotnet-runtime = dotnetCorePackages.sdk_6_0;
   runtimeDeps = [ ffmpeg-full ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "https://github.com/sandreas/tone";
     description = "Cross platform utility to dump and modify audio metadata for a wide variety of formats";
