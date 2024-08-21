From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nexusmods-app: define `runtimeInputs`
Date: Wed, 21 Aug 2024 02:36:09 +0000
Message-ID: <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
In-Reply-To: <336221@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221/commits/c8c753d66d916412ebf06645dc198c10666a4044
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow overriding what is added to the PATH in the wrapper.
---
 pkgs/by-name/ne/nexusmods-app/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
index 7c6cda0b56a9..9d4c3947d97a 100644
--- a/pkgs/by-name/ne/nexusmods-app/package.nix
+++ b/pkgs/by-name/ne/nexusmods-app/package.nix
@@ -53,11 +53,13 @@ buildDotnetModule (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"
+    "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}"
     # Make associating with nxm links work on Linux
     "--set APPIMAGE ${placeholder "out"}/bin/NexusMods.App"
   ];
 
+  runtimeInputs = [ desktop-file-utils ];
+
   runtimeDeps = [
     fontconfig
     libICE
