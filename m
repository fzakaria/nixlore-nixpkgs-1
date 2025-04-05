From: "Thomas Berryhill" <thomas@berryhill.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.combinePackages: add "metadata" to linked paths
Date: Sat, 05 Apr 2025 01:58:03 +0000
Message-ID: <396181.patch.db305a78b79d@nixpkgs.nixlore.dev>
In-Reply-To: <396181@nixpkgs.nixlore.dev>
References: <396181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396181/commits/db305a78b79dd05ef6099e1b1f3cb33f3a012da4
X-GitHub-Login: oatberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables users of `dotnetCorePackages.combinePackages` to install
.NET workloads.
---
 pkgs/development/compilers/dotnet/combine-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index d040faab1069..f755c1065410 100644
--- a/pkgs/development/compilers/dotnet/combine-packages.nix
+++ b/pkgs/development/compilers/dotnet/combine-packages.nix
@@ -26,6 +26,7 @@ mkWrapper "sdk" (
     paths = dotnetPackages;
     pathsToLink = map (x: "/share/dotnet/${x}") [
       "host"
+      "metadata"
       "packs"
       "sdk"
       "sdk-manifests"
