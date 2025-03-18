From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 18 Mar 2025 12:08:08 +0000
Message-ID: <390944.patch.1520741eee4a@nixpkgs.nixlore.dev>
In-Reply-To: <390944@nixpkgs.nixlore.dev>
References: <390944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390944/commits/1520741eee4a8ef93a779439fcc01409513bc0e6
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pd/pdm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 5f6ad144c7bc..b9971b2da54f 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -21,8 +21,8 @@ let
       });
       # pdm requires hishel and subsequentially pytest-regressions -> matplotlib -> ghostscript -> jbig2dec which is AGPL only
       matplotlib = super.matplotlib.override ({ enableGhostscript = false; });
-      # pdm requires hishel and subsequentially moto -> graphql-core -> pytest-benchmark -> pygal-cairosvg -> cairocffi -> pikepdf -> jbig2dec which is AGPL only
-      cairocffi = super.cairocffi.overridePythonAttrs (old: rec {
+      # avoid many extra dependencies
+      moto = super.moto.overridePythonAttrs (old: rec {
         doCheck = false;
       });
     };
