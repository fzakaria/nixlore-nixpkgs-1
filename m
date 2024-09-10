From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Revert "nixVersions.git: improve error message"
Date: Tue, 10 Sep 2024 16:35:38 +0000
Message-ID: <341049.patch.d1c50baf0cc3@nixpkgs.nixlore.dev>
In-Reply-To: <341049@nixpkgs.nixlore.dev>
References: <341049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341049/commits/d1c50baf0cc372e8e6d478d2fbd4d7b66ad9ab27
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 757e0a34b78e7f1c0b440ee1e7af2b388a52bd1c.

(cherry picked from commit b576c486ef2e94feba02f93a4544eb6f392223a0)
---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 4c4c4ecd6632..15dd4e0a7ce8 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -224,7 +224,7 @@ in lib.makeExtensible (self: ({
     stdenv = overrideSDK stdenv { darwinMinVersion = "10.13"; };
   })).overrideAttrs (o: {
     meta.knownVulnerabilities = [
-      "Nix >= 2.24.0 and master have a vulnerability. Please downgrade from nixVersions.git to nixVersions.nix_2_23"
+      "Nix >= 2.24.0 and master have a vulnerability. Please downgrade from nix_2_24 to nix_2_23"
     ];
   });
 
