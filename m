From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scrapy-splash: mark as broken
Date: Mon, 18 Nov 2024 16:47:58 +0000
Message-ID: <357022.patch.3f7081540c5e@nixpkgs.nixlore.dev>
In-Reply-To: <357022@nixpkgs.nixlore.dev>
References: <357022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357022/commits/3f7081540c5e0eaf32bbc41315c7447b4785487f
X-GitHub-Login: r-ryantm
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
