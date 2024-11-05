From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.irc: enable local networking, unbreak on darwin
Date: Tue, 05 Nov 2024 19:43:02 +0000
Message-ID: <353894.patch.f7a5ca27d855@nixpkgs.nixlore.dev>
In-Reply-To: <353894@nixpkgs.nixlore.dev>
References: <353894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353894/commits/f7a5ca27d855e5f8f7cf27f1d285b70d5d36695f
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/irc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/irc/default.nix b/pkgs/development/python-modules/irc/default.nix
index e0bac99c8009..d81577d40bbf 100644
--- a/pkgs/development/python-modules/irc/default.nix
+++ b/pkgs/development/python-modules/irc/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "irc" ];
 
   meta = with lib; {
