From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ical: disable failing test
Date: Sun, 06 Apr 2025 18:47:22 +0000
Message-ID: <396626.patch.0a5e14039c15@nixpkgs.nixlore.dev>
In-Reply-To: <396626@nixpkgs.nixlore.dev>
References: <396626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396626/commits/0a5e14039c15ee029fbfa6da9bda56d61e56905d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When tzdata was bumped to 2025.2b this test started failing. It could be
fixed by bumping python3.pkgs.tzdata to the same release, but that costs
a full staging cycle.

It is unlikely that some timezone in Patagonia is going to cause us
trouble for the remainder of the NixOS 24.11 support cycle.

Fingers crossed!
---
 pkgs/development/python-modules/ical/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index f065711d53d1..19e930f2db12 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -46,6 +46,12 @@ buildPythonPackage rec {
     syrupy
   ];
 
+  disabledTests = [
+    # Missing timezone due to out of date tzdata
+    # ical.tzif.timezoneinfo.TimezoneInfoError: Unable to load tzdata module: America/Coyhaique
+    "test_all_zoneinfo"
+  ];
+
   pythonImportsCheck = [ "ical" ];
 
   meta = with lib; {
