From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k9s: use writableTmpDirAsHomeHook
Date: Tue, 15 Apr 2025 16:18:56 +0000
Message-ID: <398902.patch.c5b9b55ebdc0@nixpkgs.nixlore.dev>
In-Reply-To: <398902@nixpkgs.nixlore.dev>
References: <398902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398902/commits/c5b9b55ebdc09f63ab7f34400c1e2784a53299b1
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k9/k9s/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 20677c9c43be..536e3bbae70f 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -7,6 +7,7 @@
   testers,
   nix-update-script,
   k9s,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -36,8 +37,7 @@ buildGoModule rec {
 
   # TODO investigate why some config tests are failing
   doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
-  # Required to workaround test check error:
-  preCheck = "export HOME=$(mktemp -d)";
+
   # For arch != x86
   # {"level":"fatal","error":"could not create any of the following paths: /homeless-shelter/.config, /etc/xdg","time":"2022-06-28T15:52:36Z","message":"Unable to create configuration directory for k9s"}
   passthru = {
@@ -62,6 +62,8 @@ buildGoModule rec {
       --zsh <($out/bin/k9s completion zsh)
   '';
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   meta = with lib; {
     description = "Kubernetes CLI To Manage Your Clusters In Style";
     homepage = "https://github.com/derailed/k9s";
