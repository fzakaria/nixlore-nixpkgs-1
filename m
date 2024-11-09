From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.uuid6: fix package version metadata
Date: Sat, 09 Nov 2024 21:41:01 +0000
Message-ID: <354857.patch.c48cd19fe52a@nixpkgs.nixlore.dev>
In-Reply-To: <354857@nixpkgs.nixlore.dev>
References: <354857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354857/commits/c48cd19fe52a89748478f9a1fea9499a45149ff4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uuid6/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/uuid6/default.nix b/pkgs/development/python-modules/uuid6/default.nix
index e8ca415443cb..709f7156e645 100644
--- a/pkgs/development/python-modules/uuid6/default.nix
+++ b/pkgs/development/python-modules/uuid6/default.nix
@@ -15,6 +15,9 @@ buildPythonPackage rec {
     hash = "sha256-LSnX9j9ZPKruoODQ3QrYEpycZjsp4ZvfiC6GS+3xj7A=";
   };
 
+  # https://github.com/oittaa/uuid6-python/blob/e647035428d984452b9906b75bb007198533dfb1/setup.py#L12-L19
+  env.GITHUB_REF = "refs/tags/${version}";
+
   build-system = [
     setuptools
   ];
