From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] dotnet: add darwin.ICU dependency to AOT test
Date: Fri, 23 May 2025 01:45:39 +0000
Message-ID: <409985.patch.49850e8635b2@nixpkgs.nixlore.dev>
In-Reply-To: <409985@nixpkgs.nixlore.dev>
References: <409985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409985/commits/49850e8635b279101af3b34d74df84e401fd3518
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This dependency seems to have been removed accidentally along with the
framework dependencies in #398707, so the test has been broken since
then.

Fixes: dd0f03a56cf2be99f0904ff1f64e1cc5fb201d43
(cherry picked from commit b0fd9b063816d42247769799a18335d6b22c0daa)
---
 pkgs/development/compilers/dotnet/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index 48562a4c5955..a674d63e1218 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -6,6 +6,7 @@
   testers,
   runCommand,
   runCommandWith,
+  darwin,
   expect,
   curl,
   installShellFiles,
@@ -223,6 +224,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
                 ]
                 ++ lib.optional stdenv.hostPlatform.isDarwin [
                   swiftPackages.swift
+                  darwin.ICU
                 ];
               build = ''
                 dotnet restore -p:PublishAot=true
