From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud: 1.48.0 -> 1.49.0
Date: Sun, 24 Nov 2024 12:32:19 +0000
Message-ID: <358704.patch.ce26af4392a3@nixpkgs.nixlore.dev>
In-Reply-To: <358704@nixpkgs.nixlore.dev>
References: <358704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358704/commits/ce26af4392a33c4657514fa57e35bf3de82fe4e1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 002cd3366ad60ccb0f5852abc731fb935f344e1c)
---
 pkgs/by-name/hc/hcloud/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcloud/package.nix b/pkgs/by-name/hc/hcloud/package.nix
index 75baa0d446e1..c9549ba22951 100644
--- a/pkgs/by-name/hc/hcloud/package.nix
+++ b/pkgs/by-name/hc/hcloud/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "hcloud";
-  version = "1.48.0";
+  version = "1.49.0";
 
   src = fetchFromGitHub {
     owner = "hetznercloud";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-fD+aEt3jakfdrh68Ok0SiehOy3Sg+B+3HUGO8gSSxTQ=";
+    hash = "sha256-Va6OWoBSEO+u1J1jYG6O0u7urnNkAPqXPBCFCHYO7VU=";
   };
 
-  vendorHash = "sha256-QO7K7nwFIYyJ5wGwuACWxzVf8mSX7JMsrbWqm6g5RCs=";
+  vendorHash = "sha256-dwuxywNtXeup1hF4XyOLzhA6c1l1HG+JZGG7naZA75E=";
 
   ldflags = [
     "-s"
@@ -23,6 +23,8 @@ buildGoModule rec {
     "-X=github.com/hetznercloud/cli/internal/version.Version=${version}"
   ];
 
+  subPackages = [ "cmd/hcloud" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
