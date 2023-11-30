From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: mark as insecure
Date: Thu, 30 Nov 2023 14:27:52 +0000
Message-ID: <271199.patch.ee874760b519@nixpkgs.nixlore.dev>
In-Reply-To: <271199@nixpkgs.nixlore.dev>
References: <271199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271199/commits/ee874760b51991ae377c56ffe2c91717656f2b8a
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forgejo.org/2023-11-release-v1-20-6-0/
---
 .../version-management/forgejo/default.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
index b571d0a48dba..c2fc54cba20b 100644
--- a/pkgs/applications/version-management/forgejo/default.nix
+++ b/pkgs/applications/version-management/forgejo/default.nix
@@ -118,5 +118,28 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ emilylange urandom bendlas ];
     broken = stdenv.isDarwin;
     mainProgram = "gitea";
+    knownVulnerabilities = [
+      ''
+        Forgejo's API and web endpoints before version 1.20.5-1 are affected by multiple
+        critical security vulnerabilities.
+
+        Non-exhaustive list:
+         - reveal comments from issues and pull-requests from private repositories
+         - delete comments from issues and pull-requests
+         - get private release attachments
+         - delete releases and tags
+         - get ssh deployment keys (public key)
+         - get OAuth2 applications (except for the secret)
+         - 2FA not being enforced for the container registry login (docker login)
+
+        There isn't a clear way how to backport and validate all those fixes to the now EOL
+        forgejo 1.19.x and we, the forgejo nixpkgs maintainers, decided against bumping the
+        release from 1.19.x to 1.20.x due to its breaking nature.
+        Given nixpkgs 23.11 has been released by now and nixpkgs 23.05 will reach EOL very
+        soon (2023-12-31), please update to nixpkgs 23.11 instead.
+
+        Upstream: https://forgejo.org/2023-11-release-v1-20-5-1/
+      ''
+    ];
   };
 }
