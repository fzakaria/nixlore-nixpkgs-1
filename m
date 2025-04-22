From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] proton-vpn-local-agent: run pre/postInstall hooks
Date: Tue, 22 Apr 2025 21:50:57 +0000
Message-ID: <400949.patch.88d498febe47@nixpkgs.nixlore.dev>
In-Reply-To: <400949@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949/commits/88d498febe47fe9ed95d5409aaf5f6ce47c3375b
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-local-agent/default.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
index 675f83003256..513c958bb98c 100644
--- a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
@@ -46,9 +46,13 @@ buildPythonPackage rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     # manually install the python binding
     mkdir -p $out/${python.sitePackages}/proton/vpn/
     cp ./target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libpython_proton_vpn_local_agent.so $out/${python.sitePackages}/proton/vpn/local_agent.so
+
+    runHook postInstall
   '';
 
   pythonImportsCheck = [ "proton.vpn.local_agent" ];
