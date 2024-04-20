From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-rebuild: Add missing passed-through Nix options to man page
Date: Sat, 20 Apr 2024 22:14:17 +0000
Message-ID: <305639.patch.0a45a6db279b@nixpkgs.nixlore.dev>
In-Reply-To: <305639@nixpkgs.nixlore.dev>
References: <305639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305639/commits/0a45a6db279b4fdf9674ee6190b3040901cd0237
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removes the deprecated alias for --offline
Since 2021-02-07 in `nix`. See: 37352aa7e19e0bfebbd0c32985cbf79a83508538

Fixes #16770
---
 .../linux/nixos-rebuild/nixos-rebuild.8       | 36 +++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
index 8df05f9310f2..570ff5777efe 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
@@ -24,6 +24,13 @@
 .Op Fl -no-flake
 .Op Fl -override-input Ar input-name flake-uri
 .br
+.Op Fl -commit-lock-file
+.Op Fl -recreate-lock-file
+.Op Fl -update-input
+.Op Fl -no-registries
+.Op Fl -no-update-lock-file
+.Op Fl -no-write-lock-file
+.br
 .Op Fl -profile-name | p Ar name
 .Op Fl -specialisation | c Ar name
 .br
@@ -31,14 +38,26 @@
 .Op Fl -target-host Va host
 .Op Fl -use-remote-sudo
 .br
+.Op Fl -use-substitutes | -substitute-on-destination | s
+.br
 .Op Fl -show-trace
 .Op Fl I Va NIX_PATH
+.Op Fl -no-build-output | Q
+.Op Fl L
+.Op Fl -refresh
+.Op Fl -offline
 .Op Fl -verbose | v
 .Op Fl -accept-flake-config
 .Op Fl -impure
+.Op Fl -fallback
+.Op Fl -repair
 .Op Fl -max-jobs | j Va number
 .Op Fl -keep-failed | K
 .Op Fl -keep-going | k
+.Op Fl -option Ar name Ar value
+.Op Fl -quiet
+.Op Fl -print-build-logs | L
+.Op Fl -log-format Ar format
 .
 .
 .
@@ -351,7 +370,7 @@ target host. Hence the
 .Va nixpkgs.crossSystem
 setting has to match the target platform or else activation will fail.
 .
-.It Fl -use-substitutes
+.It Fl -use-substitutes , Fl s
 When set, nixos-rebuild will add
 .Fl -use-substitutes
 to each invocation of nix-copy-closure. This will only affect the behavior of
@@ -394,11 +413,25 @@ accepts various Nix-related flags, including
 .Fl -max-jobs Ns ,
 .Fl j Ns ,
 .Fl I Ns ,
+.Fl L Ns ,
 .Fl -accept-flake-config Ns ,
 .Fl -show-trace Ns ,
 .Fl -keep-failed Ns ,
+.Fl K Ns ,
 .Fl -keep-going Ns ,
+.Fl k Ns ,
 .Fl -impure Ns ,
+.Fl -fallback Ns ,
+.Fl -repair Ns ,
+.Fl -no-build-output Ns ,
+.Fl Q Ns ,
+.Fl -refresh Ns ,
+.Fl -offline Ns ,
+.Fl -option Ns ,
+.Fl -quiet Ns ,
+.Fl -print-build-logs Ns ,
+.Fl L Ns ,
+.Fl -log-format Ns ,
 .Fl -verbose Ns , and
 .Fl v Ns
 \&. See the Nix manual for details.
@@ -423,7 +456,6 @@ nixpkgs=./my-nixpkgs
 Additional options to be passed to
 .Ic ssh
 on the command line.
-.Ed
 .
 .It Ev NIXOS_SWITCH_USE_DIRTY_ENV
 Expose the the current environment variables to post activation scripts. Will
