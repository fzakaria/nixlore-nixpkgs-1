From: "meowking" <mr.meowking@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] aider-chat: fix
Date: Sun, 12 Jan 2025 11:54:13 +0000
Message-ID: <373160.patch.89072c5ae051@nixpkgs.nixlore.dev>
In-Reply-To: <373160@nixpkgs.nixlore.dev>
References: <373160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373160/commits/89072c5ae051a946bb4b9901d2b2093025a4c761
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct function: buildPythonApplication -> buildPythonPackage
---
 pkgs/development/python-modules/aider-chat/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 1a9deb7e2120..8ab78ec533ca 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -13,7 +13,7 @@ let
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
   version = "0.70.0";
-  aider-chat = python3.pkgs.buildPythonApplication {
+  aider-chat = python3.pkgs.buildPythonPackage {
     pname = "aider-chat";
     inherit version;
     pyproject = true;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 300d7667bd9f..813d9e706a00 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -135,7 +135,7 @@ self: super: with self; {
 
   ahocorasick-rs = callPackage ../development/python-modules/ahocorasick-rs { };
 
-  aider-chat = callPackage ../development/python-modules/aider-chat {};
+  aider-chat = callPackage ../development/python-modules/aider-chat { };
 
   aigpy = callPackage ../development/python-modules/aigpy { };
 
