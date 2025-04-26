From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-up: relax termcolor, unbreak
Date: Sat, 26 Apr 2025 15:37:43 +0000
Message-ID: <402064.patch.eaf4816ddbae@nixpkgs.nixlore.dev>
In-Reply-To: <402064@nixpkgs.nixlore.dev>
References: <402064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402064/commits/eaf4816ddbae10c97c6e568d70a779e5dbf001ac
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git-up/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/git-up/default.nix b/pkgs/applications/version-management/git-up/default.nix
index 6c96b5f9b79c..fb799c78e417 100644
--- a/pkgs/applications/version-management/git-up/default.nix
+++ b/pkgs/applications/version-management/git-up/default.nix
@@ -16,6 +16,10 @@ pythonPackages.buildPythonApplication rec {
     hash = "sha256-SncbnK6LxsleKRa/sSCm/8dsgPw/XJGvYfkcIeWYDy4=";
   };
 
+  pythonRelaxDeps = [
+    "termcolor"
+  ];
+
   nativeBuildInputs = with pythonPackages; [
     poetry-core
   ];
