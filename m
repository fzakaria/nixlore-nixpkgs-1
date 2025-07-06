From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pluto: set __darwinAllowLocalNetworking
Date: Sun, 06 Jul 2025 13:17:15 +0000
Message-ID: <422937.patch.c8e8151d176d@nixpkgs.nixlore.dev>
In-Reply-To: <422937@nixpkgs.nixlore.dev>
References: <422937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422937/commits/c8e8151d176de2b4695fcf7584073572c86b86da
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes tests with sandboxing on darwin.
---
 pkgs/by-name/pl/pluto/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/pluto/package.nix b/pkgs/by-name/pl/pluto/package.nix
index ed155abb7405..7867e3af7a6b 100644
--- a/pkgs/by-name/pl/pluto/package.nix
+++ b/pkgs/by-name/pl/pluto/package.nix
@@ -23,6 +23,8 @@ buildGoModule rec {
     "-X main.version=v${version}"
   ];
 
+  __darwinAllowLocalNetworking = true; # for tests
+
   meta = with lib; {
     homepage = "https://github.com/FairwindsOps/pluto";
     description = "Find deprecated Kubernetes apiVersions";
