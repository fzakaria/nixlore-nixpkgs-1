From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scrapy-splash: mark as broken
Date: Tue, 19 Nov 2024 03:04:26 +0000
Message-ID: <357142.patch.a2463693e1d3@nixpkgs.nixlore.dev>
In-Reply-To: <357142@nixpkgs.nixlore.dev>
References: <357142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357142/commits/a2463693e1d328134148905dd93bb8c53d42890f
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scrapy-splash/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/scrapy-splash/default.nix b/pkgs/development/python-modules/scrapy-splash/default.nix
index f3de180ef948..19fea2639b73 100644
--- a/pkgs/development/python-modules/scrapy-splash/default.nix
+++ b/pkgs/development/python-modules/scrapy-splash/default.nix
@@ -30,5 +30,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/scrapy-plugins/scrapy-splash";
     license = licenses.bsd3;
     maintainers = with maintainers; [ evanjs ];
+    # 2024-11-18: broken on latest scrapy due to calls to a method removed in scrapy 2.12
+    # https://github.com/scrapy-plugins/scrapy-splash/issues/314
+    # https://github.com/scrapy-plugins/scrapy-splash/pull/311
+    broken = true;
   };
 }
