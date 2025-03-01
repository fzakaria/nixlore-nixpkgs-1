From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spf-engine: 3.0.4 -> 3.1.0
Date: Sat, 01 Mar 2025 11:38:04 +0000
Message-ID: <386066.patch.0a1e9351c95d@nixpkgs.nixlore.dev>
In-Reply-To: <386066@nixpkgs.nixlore.dev>
References: <386066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386066/commits/0a1e9351c95d4e02dcecda418f4d493c21e428e8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/spf-engine/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
index ee5d6d74d1d0..bb7f9f0b7a38 100644
--- a/pkgs/servers/mail/spf-engine/default.nix
+++ b/pkgs/servers/mail/spf-engine/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonApplication rec {
   pname = "spf-engine";
-  version = "3.0.4";
-  format = "pyproject";
+  version = "3.1.0";
+  pyproject = true;
 
   src = fetchurl {
-    url = "https://launchpad.net/${pname}/${lib.versions.majorMinor version}/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Gcw7enNIb/TrZEYa0Z04ezHUmfMmc1J+aEH6FlXbhTo=";
+    url = "https://launchpad.net/${pname}/${lib.versions.majorMinor version}/${version}/+download/spf-engine-${version}.tar.gz";
+    hash = "sha256-HUuMxYFCqItLFgMSnrkwfmJWqgFGyI1RWgmljb+jkWk=";
   };
 
   nativeBuildInputs = [ flit-core ];
@@ -34,10 +34,10 @@ buildPythonApplication rec {
     "spf_engine.policyd_spf"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://launchpad.net/spf-engine/";
     description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
-    maintainers = with maintainers; [ abbradar ];
-    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ abbradar ];
+    license = lib.licenses.asl20;
   };
 }
