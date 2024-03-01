From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.akonadi: restore sqlite default
Date: Fri, 01 Mar 2024 07:00:53 +0000
Message-ID: <292495.patch.efc1f7becf44@nixpkgs.nixlore.dev>
In-Reply-To: <292495@nixpkgs.nixlore.dev>
References: <292495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292495/commits/efc1f7becf444f707fa354cc74b4922e6ac84086
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 20fd1f54b1ec..1790e7529cbc 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -13,4 +13,6 @@ mkKdeDerivation {
 
   extraNativeBuildInputs = [qttools shared-mime-info];
   extraBuildInputs = [kaccounts-integration accounts-qt xz];
+
+  extraCmakeFlags = ["-DDATABASE_BACKEND=SQLITE"];
 }
