From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarshal_0_17: remove updateScript, add no auto update comment
Date: Sat, 16 Nov 2024 06:23:35 +0000
Message-ID: <356383.patch.ecdd878381b4@nixpkgs.nixlore.dev>
In-Reply-To: <356383@nixpkgs.nixlore.dev>
References: <356383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356383/commits/ecdd878381b425982f04c0c3d5480598d874f1f4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using a throw breaks the nixpkgs-update updateScript service

(cherry picked from commit 7706fa05a74662e712fda38b51ecdda9653afad9)
---
 pkgs/by-name/re/remarshal_0_17/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
index 1a178a236e0e..6dfeddad0fbd 100644
--- a/pkgs/by-name/re/remarshal_0_17/package.nix
+++ b/pkgs/by-name/re/remarshal_0_17/package.nix
@@ -50,7 +50,7 @@ pythonPackages.buildPythonApplication rec {
 
   nativeCheckInputs = [ pythonPackages.pytestCheckHook ];
 
-  passthru.updateScript = throw "This package is pinned to 0.17.1 for YAML 1.1 support";
+  # nixpkgs-update: no auto update
 
   meta = with lib; {
     changelog = "https://github.com/remarshal-project/remarshal/releases/tag/v${version}";
