From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] Update editorConfig redfish.nix
Date: Wed, 21 Aug 2024 12:50:15 +0000
Message-ID: <336321.patch.29ae0282935c@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/29ae0282935c7c2e02b66ae7db9970f9c7287de7
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/redfish.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/redfish.nix b/pkgs/servers/monitoring/prometheus/redfish.nix
index 6fbc010f3bb8..2257de44e11f 100644
--- a/pkgs/servers/monitoring/prometheus/redfish.nix
+++ b/pkgs/servers/monitoring/prometheus/redfish.nix
@@ -2,17 +2,14 @@
 
 buildGoModule rec {
   pname = "redfish-exporter";
-  version = "0.11.0"; 
-
+  version = "0.11.0";
   src = fetchFromGitHub {
     owner = "jenningsloy318";
     repo = "redfish_exporter";
     rev = "d388474c4024d09df0f3ab0290068e9072a7cf21";
     hash = "sha256-TkbME8rdmDvxzpK3KKk4XKS35oVGWaDVBzqiAjx+6sA==";
   };
-
   vendorHash = "sha256-M/5n6LFX8T0BCbM/TdA1qJN/3lNXLi/ZVlWucenp0yk=";
-  
   ldflags = [
     "-X 'main.Version=${version}'"
     "-X 'main.BuildRevision=${src.rev}'"
