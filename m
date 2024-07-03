From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-agent: fix
Date: Wed, 03 Jul 2024 15:54:09 +0000
Message-ID: <324370.patch.46d21a43d355@nixpkgs.nixlore.dev>
In-Reply-To: <324370@nixpkgs.nixlore.dev>
References: <324370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324370/commits/46d21a43d355ba7807b5bd8fbfe849ea234585b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8712d89768b19620292e02222b2e588493ab5742)
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 4116e28858ed..0b1d157af5d3 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , cmake
-, buildGoModule
+, buildGo121Module
 , makeWrapper
 , fetchFromGitHub
 , pythonPackages
@@ -37,7 +37,7 @@ let
     cmakeFlags = ["-DBUILD_DEMO=OFF" "-DDISABLE_PYTHON2=ON"];
   };
 
-in buildGoModule rec {
+in buildGo121Module rec {
   pname = "datadog-agent";
   inherit src version;
 
