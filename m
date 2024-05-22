From: "Elliott Clark" <elliott@batteriesincl.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir-ls: 0.21.1 -> 0.21.3
Date: Wed, 22 May 2024 16:59:03 +0000
Message-ID: <313735.patch.4da6c3521ad9@nixpkgs.nixlore.dev>
In-Reply-To: <313735@nixpkgs.nixlore.dev>
References: <313735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313735/commits/4da6c3521ad9bb187de0ef38af5828c03a9f137b
X-GitHub-Login: elliottneilclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary:
0.21.3 contains a potential fix for memory leaks. This is the update.

Test Plan:
`nix-build . -A elixir-ls`
`nixpkgs-review wip`
---
 pkgs/development/beam-modules/elixir-ls/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/elixir-ls/default.nix b/pkgs/development/beam-modules/elixir-ls/default.nix
index f918916a3a67..144ffb55e95e 100644
--- a/pkgs/development/beam-modules/elixir-ls/default.nix
+++ b/pkgs/development/beam-modules/elixir-ls/default.nix
@@ -4,13 +4,12 @@
 
 let
   pname = "elixir-ls";
-  version = "0.21.1";
+  version = "0.21.3";
   src = fetchFromGitHub {
     owner = "elixir-lsp";
     repo = "elixir-ls";
     rev = "v${version}";
-    hash = "sha256-OBLSj1nqv/p1FYg7DapCnr4EU2EW51MQM+YnZqDkcB4=";
-    fetchSubmodules = true;
+    hash = "sha256-IzHvJQ7UdGXFeSyNYKeHlDuY/o1y/E4fM+lG3t9J2HM=";
   };
 in
 mixRelease {
