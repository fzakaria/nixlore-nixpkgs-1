From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] datadog-agent: unpin Go builder
Date: Fri, 28 Mar 2025 14:36:38 +0000
Message-ID: <394017.patch.f9b5b73f03f0@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/f9b5b73f03f071a41edfe6b8069ee22bf9109261
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 377e4364082b..d2ccb30dbb5b 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   cmake,
-  buildGo122Module,
+  buildGoModule,
   makeWrapper,
   fetchFromGitHub,
   pythonPackages,
@@ -43,7 +43,7 @@ let
   };
 
 in
-buildGo122Module rec {
+buildGoModule rec {
   pname = "datadog-agent";
   inherit src version;
 
