From: "Matt Bryant" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] functiontrace: add functiontrace-server dependency
Date: Tue, 22 Apr 2025 08:05:12 +0000
Message-ID: <400768.patch.c676783451aa@nixpkgs.nixlore.dev>
In-Reply-To: <400768@nixpkgs.nixlore.dev>
References: <400768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400768/commits/c676783451aa68fc69a3745913229272f6938441
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/functiontrace/default.nix       | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/functiontrace/default.nix b/pkgs/development/python-modules/functiontrace/default.nix
index 505c5f14d9e8..7da09ce41208 100644
--- a/pkgs/development/python-modules/functiontrace/default.nix
+++ b/pkgs/development/python-modules/functiontrace/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   toml,
+  functiontrace-server,
 }:
 
 buildPythonPackage rec {
@@ -23,10 +24,21 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "functiontrace" ];
 
+  # `functiontrace` needs `functiontrace-server` in its path.
+  # Technically we also need this when running via a Python import, such as for
+  # `python3 -m functiontrace`, but that's a less common use-case.
+  postFixup = ''
+    wrapProgram $out/bin/functiontrace \
+      --prefix PATH : ${lib.makeBinPath [ functiontrace-server ]}
+  '';
+
   meta = with lib; {
     homepage = "https://functiontrace.com";
     description = "Python module for Functiontrace";
     license = licenses.prosperity30;
-    maintainers = with maintainers; [ mathiassven ];
+    maintainers = with maintainers; [
+      mathiassven
+      tehmatt
+    ];
   };
 }
