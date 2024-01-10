From: "Brian Camacho" <hello@briancamacho.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-lfs: 3.4.1 -> cd04b35
Date: Wed, 10 Jan 2024 23:12:31 +0000
Message-ID: <280140.patch.1d2a89161dd1@nixpkgs.nixlore.dev>
In-Reply-To: <280140@nixpkgs.nixlore.dev>
References: <280140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280140/commits/1d2a89161dd1e918856562c459be76ea1e103371
X-GitHub-Login: lucia3e8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-lfs/default.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
index 6988e590cf72..8b4c953316e3 100644
--- a/pkgs/applications/version-management/git-lfs/default.nix
+++ b/pkgs/applications/version-management/git-lfs/default.nix
@@ -2,23 +2,26 @@
 
 buildGoModule rec {
   pname = "git-lfs";
-  version = "3.4.1";
+  # Inclues git compatibility fixes which are in master, but no official release
+  version = "unstable-2023-01-10";
+  # This is the commit hash on the upstream repo, used for vendoring
+  upstreamVersion = "cd04b35";
 
   src = fetchFromGitHub {
     owner = "git-lfs";
     repo = "git-lfs";
-    rev = "v${version}";
-    hash = "sha256-XqxkNCC2yzUTVOi/1iDsnxtLkw4jfQuBh9UsjtZ1zVc=";
+    rev = "cd04b3598344a57d22cd5e6ce2658a719de848e3";
+    hash = "sha256-JHfTge+vmjNKkbBeICaJ9srGSNdPIV8fPS9Xs8WSDMs=";
   };
 
-  vendorHash = "sha256-VmPeQYWOHFqFLHKcKH3WHz50yx7GMHVIDPzqiVwwjSg=";
+  vendorHash = "sha256-N8HB2qwBxjzfNucftHxmX2W9srCx62pjmkCWzwiCj/I=";
 
   nativeBuildInputs = [ asciidoctor installShellFiles ];
 
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/git-lfs/git-lfs/v${lib.versions.major version}/config.Vendor=${version}"
+    "-X github.com/git-lfs/git-lfs/v${lib.versions.major upstreamVersion}/config.Vendor=${upstreamVersion}"
   ];
 
   subPackages = [ "." ];
