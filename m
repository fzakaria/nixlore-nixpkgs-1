From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] fetchsvn: set meta.repository attribute
Date: Sat, 30 Mar 2024 17:50:24 +0000
Message-ID: <300286.patch.86a9039c83b9@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/86a9039c83b9bb1f5f8f274e6dc4bc9f936a4afc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchsvn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 41752eb55a7a..efb15f81388c 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -56,4 +56,6 @@ stdenvNoCC.mkDerivation {
 
   impureEnvVars = lib.fetchers.proxyImpureEnvVars;
   inherit preferLocalBuild;
+
+  meta.repository = [ url ];
 }
