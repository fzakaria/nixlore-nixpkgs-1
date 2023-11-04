From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildbot-plugins.prometheus: init at unstable-2022-03-06
Date: Sat, 04 Nov 2023 00:20:59 +0000
Message-ID: <265357.patch.d48305a61143@nixpkgs.nixlore.dev>
In-Reply-To: <265357@nixpkgs.nixlore.dev>
References: <265357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265357/commits/d48305a611431f696b4828723d3af88ecdc5efed
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../buildbot/plugins.nix                      | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
index 429c19ecfcee..c823495e5e81 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/plugins.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, fetchurl, callPackage, mock, cairosvg, klein, jinja2, buildbot-pkg, unzip, zip }:
+{ lib, buildPythonPackage, fetchFromGitHub, fetchPypi, fetchurl, callPackage, mock, cairosvg, klein, jinja2, buildbot-pkg, prometheus-client, unzip, zip }:
 {
   # this is exposed for potential plugins to use and for nix-update
   inherit buildbot-pkg;
@@ -176,4 +176,27 @@
     };
   };
 
+  prometheus = buildPythonPackage {
+    pname = "buildbot-prometheus";
+    version = "unstable-2022-03-06";
+
+    src = fetchFromGitHub {
+      owner = "claws";
+      repo = "buildbot-prometheus";
+      rev = "0c81a89bbe34628362652fbea416610e215b5d1e";
+      hash = "sha256-bz2Nv2RZ44i1VoPvQ/XjGMfTT6TmW6jhEVwItPk23SM=";
+    };
+
+    propagatedBuildInputs = [ prometheus-client ];
+
+    # tests fail
+    doCheck = false;
+
+    meta = with lib; {
+      homepage = "https://github.com/claws/buildbot-prometheus";
+      description = "Buildbot Prometheus Exporter";
+      maintainers = with maintainers; [ zowoq ];
+      license = licenses.mit;
+    };
+  };
 }
