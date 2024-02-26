From: "yihuang" <yi.codeplayer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix darwin-builder doc
Date: Mon, 26 Feb 2024 07:48:05 +0000
Message-ID: <291518.patch.b5dfaa51b9d1@nixpkgs.nixlore.dev>
In-Reply-To: <291518@nixpkgs.nixlore.dev>
References: <291518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291518/commits/b5dfaa51b9d1fe9fef45c1e8739f562b2da299be
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/darwin-builder.section.md | 5 ++++-
 pkgs/top-level/darwin-packages.nix     | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
index bf6ef906ca5a..788cd6da750e 100644
--- a/doc/packages/darwin-builder.section.md
+++ b/doc/packages/darwin-builder.section.md
@@ -97,6 +97,7 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
         { virtualisation = {
             host.pkgs = pkgs;
             darwin-builder.workingDirectory = "/var/lib/darwin-builder";
+            darwin-builder.hostPort = 22;
           };
         }
       ];
@@ -110,7 +111,9 @@ $ sudo launchctl kickstart -k system/org.nixos.nix-daemon
           {
             nix.distributedBuilds = true;
             nix.buildMachines = [{
-              hostName = "ssh://builder@localhost";
+              hostName = "localhost";
+              sshUser = "builder";
+              sshKey = "/etc/nix/builder_ed25519";
               system = linuxSystem;
               maxJobs = 4;
               supportedFeatures = [ "kvm" "benchmark" "big-parallel" ];
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 73943fb3b8a3..78ad4434f1c3 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -234,7 +234,7 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
 
-  # See doc/builders/special/darwin-builder.section.md
+  # See doc/packages/darwin-builder.section.md
   linux-builder = lib.makeOverridable ({ modules }:
     let
       toGuest = builtins.replaceStrings [ "darwin" ] [ "linux" ];
