From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pipq: fix on darwin
Date: Fri, 17 Jan 2025 22:29:15 +0000
Message-ID: <374657.patch.20e53fbc3b2a@nixpkgs.nixlore.dev>
In-Reply-To: <374657@nixpkgs.nixlore.dev>
References: <374657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374657/commits/20e53fbc3b2a9b8b228a0f9e3de27bdc8f6482c0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/piqp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/piqp/default.nix b/pkgs/development/python-modules/piqp/default.nix
index 22ab19aa442c..5abc64e982ee 100644
--- a/pkgs/development/python-modules/piqp/default.nix
+++ b/pkgs/development/python-modules/piqp/default.nix
@@ -40,7 +40,10 @@ buildPythonPackage rec {
         "${major python.pythonVersion}${minor python.pythonVersion}";
 
       # E.g. "linux-aarch64"
-      platform = with stdenv.hostPlatform.parsed; "${kernel.name}-${cpu.name}";
+      platform =
+        with stdenv.hostPlatform;
+        (lib.optionalString (!isDarwin) "${parsed.kernel.name}-${parsed.cpu.name}")
+        + (lib.optionalString isDarwin "macosx-${darwinMinVersion}-${darwinArch}");
     in
     ''
       build="build/temp.${platform}-cpython-${pythonVersionMajorMinor}/${pname}.${pname}"
