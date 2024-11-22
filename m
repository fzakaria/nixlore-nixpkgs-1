From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.jsonformatter: refactor
Date: Fri, 22 Nov 2024 04:08:42 +0000
Message-ID: <358055.patch.00b0dc5bbdfc@nixpkgs.nixlore.dev>
In-Reply-To: <358055@nixpkgs.nixlore.dev>
References: <358055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358055/commits/00b0dc5bbdfc26f6c579c2f77b4e3ec95532bc80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 .../development/python-modules/jsonformatter/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonformatter/default.nix b/pkgs/development/python-modules/jsonformatter/default.nix
index 94200a889cce..a8af9de60a87 100644
--- a/pkgs/development/python-modules/jsonformatter/default.nix
+++ b/pkgs/development/python-modules/jsonformatter/default.nix
@@ -8,22 +8,23 @@
 buildPythonPackage rec {
   pname = "jsonformatter";
   version = "0.3.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MyColorfulDays";
-    repo = pname;
+    repo = "jsonformatter";
     rev = "refs/tags/v${version}";
     hash = "sha256-A+lsSBrm/64w7yMabmuAbRCLwUUdulGH3jB/DbYJ2QY=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "jsonformatter" ];
 
   meta = with lib; {
-    description = "jsonformatter is a formatter for python output json log, e.g. output LogStash needed log";
+    description = "Formatter to output JSON log, e.g. output LogStash needed log";
     homepage = "https://github.com/MyColorfulDays/jsonformatter";
+    changelog = "https://github.com/MyColorfulDays/jsonformatter/releases/tag/v${version}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ gador ];
   };
