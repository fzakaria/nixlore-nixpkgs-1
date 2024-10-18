From: "TudbuT" <tudbut@tudbut.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revpfw3: 0.4.0 -> 0.4.2
Date: Fri, 18 Oct 2024 10:07:04 +0000
Message-ID: <349500.patch.c0f56fd03497@nixpkgs.nixlore.dev>
In-Reply-To: <349500@nixpkgs.nixlore.dev>
References: <349500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349500/commits/c0f56fd034976f81487327a0f19b9aac4185beae
X-GitHub-Login: TudbuT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revpfw3/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/revpfw3/package.nix b/pkgs/by-name/re/revpfw3/package.nix
index d7ae4ac43fbe..6858f84354b2 100644
--- a/pkgs/by-name/re/revpfw3/package.nix
+++ b/pkgs/by-name/re/revpfw3/package.nix
@@ -2,10 +2,13 @@
   lib,
   fetchgit,
   rustPlatform,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "revpfw3";
-  version = "0.4.0";
+  version = "0.4.2";
+
+  passthru.updateScript = nix-update-script { };
 
   src = fetchgit {
     url = "https://git.tudbut.de/tudbut/revpfw3";
@@ -13,7 +16,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-v8BtgQYdELui5Yu8kpE5f97MSo/WhNah+e1xXhZGJwM=";
   };
 
-  cargoHash = "sha256-0AVp6fQq/NCkvKcK5ALbFNxNkt0NgbOmGlmDBGxwONQ=";
+  cargoHash = "sha256-MmVN4NmwSZiWYh7uMAQ+OogJT1kRLoB2q6gVfoaer54=";
 
   meta = {
     description = "Reverse proxy to bypass the need for port forwarding";
