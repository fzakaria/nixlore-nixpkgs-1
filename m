From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
Date: Tue, 22 Oct 2024 19:52:31 +0000
Message-ID: <350542.patch.868f95012156@nixpkgs.nixlore.dev>
In-Reply-To: <350542@nixpkgs.nixlore.dev>
References: <350542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350542/commits/868f95012156a4a2360be60606a2f08b59e16a85
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/dirigera_platform/package.nix         | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
index b01a0dd8a89a..4cc44ef19db0 100644
--- a/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dirigera_platform/package.nix
@@ -17,15 +17,13 @@ buildHomeAssistantComponent rec {
     hash = "sha256-ftJUmJ5UWgm22YBfCIBAxRjG+niougw5ekrQNuSRgzI=";
   };
 
-  propagatedBuildInputs = [
-    dirigera
-  ];
-
   postPatch = ''
     substituteInPlace custom_components/dirigera_platform/manifest.json \
       --replace-fail "0.0.1" "${version}"
   '';
 
+  dependencies = [ dirigera ];
+
   meta = with lib; {
     description = "Home-assistant integration for IKEA Dirigera hub";
     homepage = "https://github.com/sanjoyg/dirigera_platform";
