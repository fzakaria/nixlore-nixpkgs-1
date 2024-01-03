From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ml-dtypes: Fix broken tests
Date: Wed, 03 Jan 2024 19:23:02 +0000
Message-ID: <278543.patch.0e376a8c4212@nixpkgs.nixlore.dev>
In-Reply-To: <278543@nixpkgs.nixlore.dev>
References: <278543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278543/commits/0e376a8c4212dd367f0418cc8e7792587274935d
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ml-dtypes/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index 9b99c06ce40a..c182ff70eff1 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -34,6 +34,10 @@ buildPythonPackage rec {
       url = "https://github.com/jax-ml/ml_dtypes/commit/c082a2df6bc0686b35c4b4a303fd1990485e181f.patch";
       hash = "sha256-aVJy9vT00b98xOrJCdbCHSZBI3uyjafmN88Z2rjBS48=";
     })
+    (fetchpatch {
+      url = "https://github.com/jax-ml/ml_dtypes/commit/79e4a1a5c5d85be5dd3ab9427eb0810cbeca2f99.patch";
+      hash = "sha256-8ClenaAhKx0Pi6qTSDPr8MKjYV67skiGq6QKYlt3T5o=";
+    })
   ];
 
   postPatch = ''
