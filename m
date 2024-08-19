From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.open-clip-torch: fix failing tests
Date: Mon, 19 Aug 2024 01:46:53 +0000
Message-ID: <335712.patch.6edacdf0ff1c@nixpkgs.nixlore.dev>
In-Reply-To: <335712@nixpkgs.nixlore.dev>
References: <335712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335712/commits/6edacdf0ff1cd1309dd11babb7b9c777379b646a
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/open-clip-torch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
index 7efac863326c..00ca7dddc43f 100644
--- a/pkgs/development/python-modules/open-clip-torch/default.nix
+++ b/pkgs/development/python-modules/open-clip-torch/default.nix
@@ -69,6 +69,11 @@ buildPythonPackage rec {
       "test_inference_with_data"
       "test_pretrained_text_encoder"
       "test_training_mt5"
+      # fails after webdataset update to 0.2.96
+      "test_single_source"
+      "test_two_sources"
+      "test_two_sources_same_weights"
+      "test_two_sources_with_upsampling"
       # fails due to type errors
       "test_num_shards"
     ]
