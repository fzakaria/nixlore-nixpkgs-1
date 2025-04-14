From: "Thomas Berryhill" <thomas@berryhill.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] dotnetCorePackages.combinePackages: add "metadata" to linked paths
Date: Mon, 14 Apr 2025 21:02:26 +0000
Message-ID: <398678.patch.5e1951154b60@nixpkgs.nixlore.dev>
In-Reply-To: <398678@nixpkgs.nixlore.dev>
References: <398678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398678/commits/5e1951154b605bd510b082ed15363d9d7c0d760a
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables users of `dotnetCorePackages.combinePackages` to install
.NET workloads.

(cherry picked from commit db305a78b79dd05ef6099e1b1f3cb33f3a012da4)
---
 pkgs/development/compilers/dotnet/combine-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
index 845abf890ff3..27a5fdc04e9f 100644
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
