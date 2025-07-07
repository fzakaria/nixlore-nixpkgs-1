From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwhoisd: 0.1.0-unstable-2024-02-24 -> 0.1.1
Date: Mon, 07 Jul 2025 22:59:20 +0000
Message-ID: <423334.patch.09bc9a094de3@nixpkgs.nixlore.dev>
In-Reply-To: <423334@nixpkgs.nixlore.dev>
References: <423334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423334/commits/09bc9a094de36a7c31052f8d4938a22b4df23999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kgaughan/uwhoisd/compare/refs/tags/v0.1.0-unstable-2024-02-24...refs/tags/v0.1.1

Changelog: https://github.com/kgaughan/uwhoisd/blob/v0.1.1/ChangeLog
---
 pkgs/by-name/uw/uwhoisd/package.nix | 33 +++++++++++------------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/uw/uwhoisd/package.nix b/pkgs/by-name/uw/uwhoisd/package.nix
index c14678502250..4beabbf1eeeb 100644
--- a/pkgs/by-name/uw/uwhoisd/package.nix
+++ b/pkgs/by-name/uw/uwhoisd/package.nix
@@ -6,42 +6,33 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "uwhoisd";
-  version = "0.1.0-unstable-2024-02-24";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "Lookyloo";
+    owner = "kgaughan";
     repo = "uwhoisd";
-    rev = "31ce5e83b8fcf200098fd5120d9c856f3f80e3f7";
-    hash = "sha256-lnPGKF9pJ2NFIsx4HFdRip6R+vGVr9TYzvU89iwBc5g=";
+    tag = "v${version}";
+    hash = "sha256-ncllROnKFwsSalbkQIOt/sQO0qxybAgxrVnYOC+9InY=";
   };
 
-  pythonRelaxDeps = [
-    "beautifulsoup4"
-    "tornado"
-  ];
-
   build-system = with python3.pkgs; [
-    poetry-core
+    hatchling
+    hatch-vcs
   ];
 
-  propagatedBuildInputs =
-    with python3.pkgs;
-    [
-      beautifulsoup4
-      publicsuffix2
-      redis
-      tornado
-    ]
-    ++ redis.optional-dependencies.hiredis;
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    requests
+  ];
 
   # Project has no tests
   doCheck = false;
 
   meta = {
     description = "Universal WHOIS proxy server";
-    homepage = "https://github.com/Lookyloo/uwhoisd";
-    changelog = "https://github.com/Lookyloo/uwhoisd/blob/${version}/ChangeLog";
+    homepage = "https://github.com/kgaughan/uwhoisd";
+    changelog = "https://github.com/kgaughan/uwhoisd/blob/${src.tag}/ChangeLog";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
