From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiohttp-middlewares: relax async-timeout
Date: Wed, 05 Mar 2025 10:29:19 +0000
Message-ID: <387258.patch.00b3325cc45a@nixpkgs.nixlore.dev>
In-Reply-To: <387258@nixpkgs.nixlore.dev>
References: <387258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387258/commits/00b3325cc45a0c658b51df363112f33ddfb34af2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-middlewares/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-middlewares/default.nix b/pkgs/development/python-modules/aiohttp-middlewares/default.nix
index f762840561a2..b31deb2b3c0d 100644
--- a/pkgs/development/python-modules/aiohttp-middlewares/default.nix
+++ b/pkgs/development/python-modules/aiohttp-middlewares/default.nix
@@ -25,6 +25,8 @@ buildPythonPackage rec {
     hash = "sha256-jUH1XhkytRwR76wUTsGQGu6m8s+SZ/GO114Lz9atwE8=";
   };
 
+  pythonRelaxDeps = [ "async-timeout" ];
+
   postPatch = ''
     sed -i "/addopts/d" pyproject.toml
   '';
