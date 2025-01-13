From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: make version check functions use full version
Date: Mon, 13 Jan 2025 07:23:52 +0000
Message-ID: <373380.patch.61285018713b@nixpkgs.nixlore.dev>
In-Reply-To: <373380@nixpkgs.nixlore.dev>
References: <373380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373380/commits/61285018713b7040443028da97c4448f63b6f53d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/passthrufun.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index fde2bab1e86c..65b8656ebe2f 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -139,8 +139,8 @@ rec {
     sitePackages
     ;
   inherit sourceVersion;
-  pythonAtLeast = lib.versionAtLeast pythonVersion;
-  pythonOlder = lib.versionOlder pythonVersion;
+  pythonAtLeast = with sourceVersion; lib.versionAtLeast "${major}.${minor}.${patch}";
+  pythonOlder = with sourceVersion; lib.versionOlder "${major}.${minor}.${patch}";
   inherit hasDistutilsCxxPatch;
   pythonOnBuildForHost = pythonOnBuildForHost_overridden;
 
