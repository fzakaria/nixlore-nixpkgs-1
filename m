From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perl: add comment why enableParallelBuilding is disabled
Date: Thu, 29 Feb 2024 14:36:32 +0000
Message-ID: <292344.patch.aeb09c602bc9@nixpkgs.nixlore.dev>
In-Reply-To: <292344@nixpkgs.nixlore.dev>
References: <292344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292344/commits/aeb09c602bc9e08baa86cadbc6dbc8fdbd6f0a0f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only a partial explanation but it's better to have at least this much in code
such that people don't have to dig it out of old PR comments.
---
 pkgs/development/interpreters/perl/interpreter.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 8861a0ed0456..182bf6494ca8 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -123,6 +123,10 @@ stdenv.mkDerivation (rec {
 
   dontAddPrefix = !crossCompiling;
 
+  # FIXME @stigtsp disabled this in https://github.com/NixOS/nixpkgs/pull/241848
+  # but does not fully remember what exact issue they caused in local builds.
+  # @Atemu: This should be investigated and either be enabled again or have a
+  # good reason attached why it's disabled.
   enableParallelBuilding = false;
 
   # perl includes the build date, the uname of the build system and the
