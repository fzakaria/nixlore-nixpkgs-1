From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.oryx: mark as broken
Date: Mon, 24 Feb 2025 22:43:26 +0000
Message-ID: <384879.patch.42b311198748@nixpkgs.nixlore.dev>
In-Reply-To: <384879@nixpkgs.nixlore.dev>
References: <384879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384879/commits/42b311198748f6d4296efbdbd0d90b9f87a99524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oryx/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/oryx/default.nix b/pkgs/development/python-modules/oryx/default.nix
index 169902c8a5be..07f0302104df 100644
--- a/pkgs/development/python-modules/oryx/default.nix
+++ b/pkgs/development/python-modules/oryx/default.nix
@@ -114,5 +114,8 @@ buildPythonPackage rec {
     changelog = "https://github.com/jax-ml/oryx/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    # oryx seems to be incompatible with jax 0.5.1
+    # 237 additional test failures are resulting from the jax bump.
+    broken = true;
   };
 }
