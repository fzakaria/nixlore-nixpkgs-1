From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] fetchsvn: set meta.repository attribute
Date: Mon, 29 Jul 2024 02:08:11 +0000
Message-ID: <330756.patch.a35bb610facb@nixpkgs.nixlore.dev>
In-Reply-To: <330756@nixpkgs.nixlore.dev>
References: <330756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330756/commits/a35bb610facb3a3fbdafe88b1634c31e8e8467ac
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
