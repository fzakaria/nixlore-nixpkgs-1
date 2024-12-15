From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glances: fix test_105_network_plugin_method failing on aarch64-linux
Date: Sun, 15 Dec 2024 19:00:46 +0000
Message-ID: <365414.patch.d781099f1a7e@nixpkgs.nixlore.dev>
In-Reply-To: <365414@nixpkgs.nixlore.dev>
References: <365414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365414/commits/d781099f1a7ec3cec93e767ac90363adfce8b33b
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 9fa8f0777043..9082c8cfb2ce 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -44,6 +44,13 @@ buildPythonApplication rec {
       url = "https://github.com/nicolargo/glances/commit/07656fd7ff67e4b189aa14ca1645c90a580d72f1.patch";
       hash = "sha256-laE4pYGiaLqJh1CmGYkVHsFD2/4C5t0PfTLrGPVzvEs=";
     })
+    # Fixes test_105_network_plugin_method failing on aarch64-linux
+    # Remove on releases after 4.2.1
+    (fetchpatch {
+      name = "aarch64_linux-test_105_network_plugin_method.patch";
+      url = "https://github.com/nicolargo/glances/commit/d9725d623f7d459232c2eb7a4887080772982447.patch";
+      hash = "sha256-xLDAO8QmgvO9BnRbIs3nSROrJ2tIL9B/S/2vpS53hwQ=";
+    })
   ];
 
   build-system = [ setuptools ];
