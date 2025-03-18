From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdm: fix AGPL issues
Date: Tue, 18 Mar 2025 12:08:07 +0000
Message-ID: <390944.patch.9f12d3396de9@nixpkgs.nixlore.dev>
In-Reply-To: <390944@nixpkgs.nixlore.dev>
References: <390944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390944/commits/9f12d3396de9ca57f3688d4d38bb442025a91ee9
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index b89368fc0068..5f6ad144c7bc 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -19,6 +19,12 @@ let
           hash = "sha256-UBdgFN+fvbjz+rp8+rog8FW2jwO/jCfUPV7UehJKiV8=";
         };
       });
+      # pdm requires hishel and subsequentially pytest-regressions -> matplotlib -> ghostscript -> jbig2dec which is AGPL only
+      matplotlib = super.matplotlib.override ({ enableGhostscript = false; });
+      # pdm requires hishel and subsequentially moto -> graphql-core -> pytest-benchmark -> pygal-cairosvg -> cairocffi -> pikepdf -> jbig2dec which is AGPL only
+      cairocffi = super.cairocffi.overridePythonAttrs (old: rec {
+        doCheck = false;
+      });
     };
   };
 in
