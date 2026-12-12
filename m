From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: patch ruby shebangs for executable scripts in gems
Date: Sat, 12 Dec 2026 12:43:05 +0000
Message-ID: <601321.patch.800e68dae08b@nixpkgs.nixlore.dev>
In-Reply-To: <601321@nixpkgs.nixlore.dev>
References: <601321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601321/commits/800e68dae08bb0e444dc5129a8f031cf63d87e57
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index f7778be7c013..fb0714e7ce61 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -329,6 +329,10 @@ let
               $rbConfig $out/lib/libruby*
           '';
 
+          postFixup = ''
+            HOST_PATH=$out/bin patchShebangs --host $out/lib/ruby/gems
+          '';
+
           # TODO: this check got relaxed on darwin;
           # see https://github.com/NixOS/nixpkgs/pull/499156#issuecomment-4221517043
           installCheckPhase = ''
