From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gocovsh: minor refactor
Date: Sat, 14 Dec 2024 04:36:06 +0000
Message-ID: <365107.patch.923df37b8819@nixpkgs.nixlore.dev>
In-Reply-To: <365107@nixpkgs.nixlore.dev>
References: <365107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365107/commits/923df37b88191ffa75e4d137c1a97d0774cda0e1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/go/gocovsh/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gocovsh/package.nix b/pkgs/by-name/go/gocovsh/package.nix
index 8662e1176329..eecc843a5568 100644
--- a/pkgs/by-name/go/gocovsh/package.nix
+++ b/pkgs/by-name/go/gocovsh/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  gocovsh, # self
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -26,7 +25,9 @@ buildGoModule rec {
     "-X main.date=19700101T000000Z"
   ];
 
-  passthru.tests.version = testers.testVersion { package = gocovsh; };
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
 
   meta = {
     description = "Go Coverage in your terminal: a tool for exploring Go Coverage reports from the command line";
