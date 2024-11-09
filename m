From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pkgs.formats.yaml: create an alias for yaml_1_1
Date: Sat, 09 Nov 2024 05:33:40 +0000
Message-ID: <354687.patch.29fbef9adbe8@nixpkgs.nixlore.dev>
In-Reply-To: <354687@nixpkgs.nixlore.dev>
References: <354687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354687/commits/29fbef9adbe8c4851d0b00649adf885ccab0aafa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To keep assumptions about pkgs.formats.yaml in tact we pin it to a format
that will emit YAML 1.1.

Future usage should specify the YAML version explicitly.
---
 pkgs/pkgs-lib/formats.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 556290be5f4e..8afccf3e0348 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -76,8 +76,9 @@ rec {
 
   };
 
-  yaml = {}: {
+  yaml = yaml_1_1;
 
+  yaml_1_1 = {}: {
     generate = name: value: pkgs.callPackage ({ runCommand, remarshal_0_17 }: runCommand name {
       nativeBuildInputs = [ remarshal_0_17 ];
       value = builtins.toJSON value;
