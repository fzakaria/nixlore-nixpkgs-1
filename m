From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dae: add passthru.updateScript
Date: Sat, 28 Sep 2024 00:30:03 +0000
Message-ID: <344980.patch.55a77e199391@nixpkgs.nixlore.dev>
In-Reply-To: <344980@nixpkgs.nixlore.dev>
References: <344980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344980/commits/55a77e199391e2358cce831cb6e2cc5fe1f344f1
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dae/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
index 330c02dea26b..dce001decfab 100644
--- a/pkgs/tools/networking/dae/default.nix
+++ b/pkgs/tools/networking/dae/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   buildGoModule,
   nixosTests,
+  gitUpdater,
 }:
 buildGoModule rec {
   pname = "dae";
@@ -51,6 +52,10 @@ buildGoModule rec {
     inherit (nixosTests) dae;
   };
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = with lib; {
     description = "Linux high-performance transparent proxy solution based on eBPF";
     homepage = "https://github.com/daeuniverse/dae";
