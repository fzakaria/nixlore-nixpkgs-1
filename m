From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] garage_0_x: disable tests
Date: Mon, 23 Jun 2025 13:45:45 +0000
Message-ID: <419267.patch.f1671cc197d3@nixpkgs.nixlore.dev>
In-Reply-To: <419267@nixpkgs.nixlore.dev>
References: <419267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419267/commits/f1671cc197d330b8e946a7f072ea7871dad5aacf
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.x is no longer supported, but until we remove from tree
we'll skip running tests on it

(cherry picked from commit c7aef91feb8aa82f5d3ff968fe17fe8cf2c403c6)
---
 pkgs/tools/filesystems/garage/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 177862b18d26..5af808b5a78b 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -92,7 +92,9 @@ let
         "k2v::poll::test_poll_item"
       ];
 
-      passthru.tests = nixosTests."garage_${lib.versions.major version}";
+      passthru.tests =
+        lib.optionalAttrs (lib.versionAtLeast version "1")
+          nixosTests."garage_${lib.versions.major version}";
 
       meta = {
         description = "S3-compatible object store for small self-hosted geo-distributed deployments";
