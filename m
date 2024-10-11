From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: mark as insecure
Date: Fri, 11 Oct 2024 17:15:33 +0000
Message-ID: <347957.patch.bdb8ebbcd69f@nixpkgs.nixlore.dev>
In-Reply-To: <347957@nixpkgs.nixlore.dev>
References: <347957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347957/commits/bdb8ebbcd69f94e3b32f6b44602f805e196bdf3b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch for this doesn't apply on 1.21 doesn't apply with half of the
hunks failing.

Moving forward on stable isn't an option either, minor releases of gitea
are also breaking.
---
 pkgs/applications/version-management/gitea/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index f9ce3a3ee451..71a8cbb6b3b6 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -89,5 +89,8 @@ buildGoModule rec {
     maintainers = with maintainers; [ ma27 techknowlogick SuperSandro2000 ];
     broken = stdenv.isDarwin;
     mainProgram = "gitea";
+    knownVulnerabilities = [
+      "Scope check of access tokens is broken (https://github.com/go-gitea/gitea/pull/32218)"
+    ];
   };
 }
