From: "Carl Calaquian" <camcalaquian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] removed commit hash
Date: Thu, 06 Mar 2025 08:04:50 +0000
Message-ID: <387533.patch.5db24ef3688f@nixpkgs.nixlore.dev>
In-Reply-To: <387533@nixpkgs.nixlore.dev>
References: <387533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387533/commits/5db24ef3688f3b1e150f528ab55a795ecf24796a
X-GitHub-Login: camcalaquian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/ory-hydra/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
index 834274a031bb..79fa86d6c78c 100644
--- a/pkgs/by-name/or/ory-hydra/package.nix
+++ b/pkgs/by-name/or/ory-hydra/package.nix
@@ -3,10 +3,10 @@
   buildGoModule,
   lib,
 }:
+
 buildGoModule rec {
   pname = "ory-hydra";
   version = "2.3.0";
-  commit = "ee8c339ddada3a42529c0416897abc32bad03bbb";
   src = fetchFromGitHub {
     owner = "ory";
     repo = "hydra";
@@ -18,12 +18,11 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  # Pass versioning information via ldflags
   ldflags = [
     "-s"
     "-w"
     "-X github.com/ory/hydra/v2/driver/config.Version=${version}"
-    "-X github.com/ory/hydra/v2/driver/config.Commit=${commit}"
+    "-X github.com/ory/hydra/v2/driver/config.Commit=${src.rev}"
   ];
 
   meta = {
