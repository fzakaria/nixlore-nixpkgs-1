From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] yapsy: add 'packaging' dependency
Date: Fri, 21 Jun 2024 21:32:52 +0000
Message-ID: <321601.patch.2c0e6327049b@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/2c0e6327049bbae921bf5cf66be9eea5f95e9a0e
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's[0] requirements.txt files don't list it as a dependency, but
it totally is one[1].

I hit a runtime error when trying to package ludios_wpull, which
itself addresses[2] yapsy's dependency on packaging.

0: https://github.com/tibonihoo/yapsy
1: https://github.com/tibonihoo/yapsy/blob/6b487b04affb19ab40adbbc87827668bea0abcee/package/yapsy/PluginInfo.py#L16
2: https://github.com/ArchiveTeam/ludios_wpull/blob/f6cf1c3375d6722a742aa7e3dc463e528eaec906/pyproject.toml#L31
---
 pkgs/development/python-modules/yapsy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index 12ad6fc215f8..3d0d425ce81d 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -4,9 +4,10 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
+  python,
 }:
 
-buildPythonPackage {
+with python.pkgs; buildPythonPackage {
   pname = "yapsy";
   version = "1.12.2-unstable-2023-03-29";
   pyproject = true;
@@ -26,6 +27,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "yapsy" ];
 
+  propagatedBuildInputs = [ packaging ];
+
   meta = with lib; {
     homepage = "https://yapsy.sourceforge.net/";
     description = "Yet another plugin system";
