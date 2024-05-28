From: "Nano Twerpus" <nanotwerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jellyfin-web: add `assert version == jellyfin.version` to `src`
Date: Tue, 28 May 2024 07:05:43 +0000
Message-ID: <315272.patch.62f30688dcd1@nixpkgs.nixlore.dev>
In-Reply-To: <315272@nixpkgs.nixlore.dev>
References: <315272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315272/commits/62f30688dcd1c1d99e6162b46b056a5f51e734b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30dac56dab94c3dfbf50cd18c0003cf2d87839c1)
---
 pkgs/servers/jellyfin/web.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
index 16e83e1f6217..f5d65ae05983 100644
--- a/pkgs/servers/jellyfin/web.nix
+++ b/pkgs/servers/jellyfin/web.nix
@@ -29,12 +29,14 @@ buildNpmPackage' rec {
   pname = "jellyfin-web";
   version = "10.9.3";
 
-  src = fetchFromGitHub {
-    owner = "jellyfin";
-    repo = "jellyfin-web";
-    rev = "v${version}";
-    hash = "sha256-duq2tilUDEzj7o3Nq3Ku5qVJm4XDqVmqkQQIK/dlTpE=";
-  };
+  src =
+    assert version == jellyfin.version;
+    fetchFromGitHub {
+      owner = "jellyfin";
+      repo = "jellyfin-web";
+      rev = "v${version}";
+      hash = "sha256-duq2tilUDEzj7o3Nq3Ku5qVJm4XDqVmqkQQIK/dlTpE=";
+    };
 
   npmDepsHash = "sha256-nKA/mR1ug1yq4+jJGhWGtAL9Zsx3KjDPqt5rkCE4LFU=";
 
