From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python-coinmarketcap: explicitly disable check
Date: Sun, 13 Apr 2025 23:27:40 +0000
Message-ID: <398465.patch.95a910a0587e@nixpkgs.nixlore.dev>
In-Reply-To: <398465@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465/commits/95a910a0587eea8b6b506181193b5db3f1ba7d21
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-coinmarketcap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
index 70a8026995da..c295295b961c 100644
--- a/pkgs/development/python-modules/python-coinmarketcap/default.nix
+++ b/pkgs/development/python-modules/python-coinmarketcap/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     "coinmarketcapapi"
   ];
 
+  doCheck = false; # Tests use the CoinMarketCap API
+
   meta = {
     description = "Python package to wrap the CoinMarketCap API";
     homepage = "https://github.com/rsz44/python-coinmarketcap";
