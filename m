From: "Rob" <86313040+robert-manchester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teller: fix build
Date: Wed, 08 Nov 2023 08:46:46 +0000
Message-ID: <266224.patch.031f2f3ceef4@nixpkgs.nixlore.dev>
In-Reply-To: <266224@nixpkgs.nixlore.dev>
References: <266224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266224/commits/031f2f3ceef4426b5982c5cc6b46fe41873927da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add HOME=$(mktemp -d) in checkPhase
---
 pkgs/development/tools/teller/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/teller/default.nix b/pkgs/development/tools/teller/default.nix
index 893077722930..a906e6c1f5e5 100644
--- a/pkgs/development/tools/teller/default.nix
+++ b/pkgs/development/tools/teller/default.nix
@@ -19,6 +19,7 @@ buildGoModule {
   # use make instead of default checks because e2e does not work with `buildGoDir`
   checkPhase = ''
     runHook preCheck
+    HOME="$(mktemp -d)"
     # We do not set trimpath for tests, in case they reference test assets
     export GOFLAGS=''${GOFLAGS//-trimpath/}
 
