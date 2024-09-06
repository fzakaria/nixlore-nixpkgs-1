From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] mkNugetDeps: unpack to source/
Date: Fri, 06 Sep 2024 02:12:58 +0000
Message-ID: <339953.patch.e78882326b67@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953/commits/e78882326b6744060af5da512311a90dd33ba0db
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unpacking to the build root was a bad idea. stdenv uses dumpVars() to
create a file env-vars containing the entire environment.  This was
being installed in the derivation output, and since it contains lots of
store paths, it was bloating the closure for every nuget package.
---
 pkgs/build-support/dotnet/make-nuget-deps/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
index 341ab82ccddb..7266a2913732 100644
--- a/pkgs/build-support/dotnet/make-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
@@ -39,8 +39,9 @@ lib.makeOverridable(
           ];
 
           unpackPhase = ''
-            unzip -nq $src
-            chmod -R +rw .
+            unzip -nqd source $src
+            chmod -R +rw source
+            cd source
           '';
 
           prePatch = ''
