From: "sbatial" <mail@kbode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gix: Move build time input to nativeBuildInputs
Date: Fri, 16 Feb 2024 16:43:12 +0000
Message-ID: <289330.patch.9f94cdd5f6ad@nixpkgs.nixlore.dev>
In-Reply-To: <289330@nixpkgs.nixlore.dev>
References: <289330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289330/commits/9f94cdd5f6ad0db714b84095e28027588edfb3b8
X-GitHub-Login: sbatial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitoxide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
index 725106552b4b..eb3ee122bf51 100644
--- a/pkgs/applications/version-management/gitoxide/default.nix
+++ b/pkgs/applications/version-management/gitoxide/default.nix
@@ -29,9 +29,9 @@ in rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-JOl/hhyuc6vqeK6/oXXMB3fGRapBsuOTaUG+BQ9QSnk=";
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ cmake pkg-config installShellFiles ];
 
-  buildInputs = [ curl installShellFiles ] ++ (if stdenv.isDarwin
+  buildInputs = [ curl ] ++ (if stdenv.isDarwin
     then [ libiconv Security SystemConfiguration ]
     else [ openssl ]);
 
