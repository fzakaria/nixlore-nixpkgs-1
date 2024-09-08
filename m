From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygame-ce: unpin cython, unbreak
Date: Sun, 08 Sep 2024 20:01:47 +0000
Message-ID: <340585.patch.09010059dbbb@nixpkgs.nixlore.dev>
In-Reply-To: <340585@nixpkgs.nixlore.dev>
References: <340585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340585/commits/09010059dbbb321f63866abe38830e508fae3e41
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-ce/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 19c422109768..c4af9f668e72 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -65,7 +65,9 @@ buildPythonPackage rec {
 
   postPatch =
     ''
+      # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
       substituteInPlace pyproject.toml \
+        --replace-fail '"cython<=3.0.10",' '"cython",' \
         --replace-fail '"meson<=1.5.0",' '"meson",' \
         --replace-fail '"sphinx<=7.2.6",' "" \
         --replace-fail '"ninja<=1.11.1.1",' ""
