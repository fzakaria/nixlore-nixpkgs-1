From: "Jose Amador Demeneghi" <20510893+JoseAmador95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceedling: use ruby 3.0
Date: Thu, 19 Oct 2023 21:55:46 +0000
Message-ID: <262150.patch.763d8f422f5c@nixpkgs.nixlore.dev>
In-Reply-To: <262150@nixpkgs.nixlore.dev>
References: <262150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262150/commits/763d8f422f5cdae9a9580c213dae5024cebb5237
X-GitHub-Login: JoseAmador95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ceedling/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/ceedling/default.nix b/pkgs/development/tools/ceedling/default.nix
index 5910b47b7424..2818fa3588a4 100644
--- a/pkgs/development/tools/ceedling/default.nix
+++ b/pkgs/development/tools/ceedling/default.nix
@@ -1,11 +1,13 @@
 { lib
 , bundlerApp
+, ruby_3_0
 }:
 
 bundlerApp {
   pname = "ceedling";
   gemdir = ./.;
   exes = [ "ceedling" ];
+  ruby = ruby_3_0;
 
   meta = with lib; {
     description = "A build system for C projects that is something of an extension around Ruby's Rake";
