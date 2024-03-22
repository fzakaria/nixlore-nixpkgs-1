From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: remove lowered priority for wrapper script
Date: Fri, 22 Mar 2024 23:28:12 +0000
Message-ID: <298203.patch.fe98be3011f8@nixpkgs.nixlore.dev>
In-Reply-To: <298203@nixpkgs.nixlore.dev>
References: <298203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298203/commits/fe98be3011f8f79c1b953ff5f402b0ec524aae21
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this could cause confusion for nix-env users:
if an old (unwrapped) version of rustc and a new wrapped version
were both installed, the unwrapped version would be preferred
---
 pkgs/build-support/rust/rustc-wrapper/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
index 0defa6355029..4e28f08374f4 100644
--- a/pkgs/build-support/rust/rustc-wrapper/default.nix
+++ b/pkgs/build-support/rust/rustc-wrapper/default.nix
@@ -1,6 +1,6 @@
 { lib, runCommand, rustc-unwrapped, sysroot ? null }:
 
-runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}" {
+runCommand "${rustc-unwrapped.pname}-${rustc-unwrapped.version}" {
   preferLocalBuild = true;
   strictDeps = true;
   inherit (rustc-unwrapped) outputs;
@@ -36,7 +36,6 @@ runCommand "${rustc-unwrapped.pname}-wrapper-${rustc-unwrapped.version}" {
 
   meta = rustc-unwrapped.meta // {
     description = "${rustc-unwrapped.meta.description} (wrapper script)";
-    priority = 10;
   };
 } ''
   mkdir -p $out/bin
