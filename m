From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] marksman: allow local networking in darwin sandbox
Date: Wed, 10 Jul 2024 14:25:58 +0000
Message-ID: <326130.patch.52f30bac311a@nixpkgs.nixlore.dev>
In-Reply-To: <326130@nixpkgs.nixlore.dev>
References: <326130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326130/commits/52f30bac311a0ce5b782578c540f09073383a7d2
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for the tests to pass.
---
 pkgs/development/tools/marksman/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
index 0cc85cf91bc7..4a0f4ca10a7a 100644
--- a/pkgs/development/tools/marksman/default.nix
+++ b/pkgs/development/tools/marksman/default.nix
@@ -20,6 +20,8 @@ buildDotnetModule rec {
   projectFile = "Marksman/Marksman.fsproj";
   dotnetBuildFlags = [ "-p:VersionString=${version}" ];
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
   testProjectFile = "Tests/Tests.fsproj";
 
