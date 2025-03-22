From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.tensorflow: remove unnecessary dependency patching
Date: Sat, 22 Mar 2025 00:57:13 +0000
Message-ID: <391992.patch.91c40e3a44a2@nixpkgs.nixlore.dev>
In-Reply-To: <391992@nixpkgs.nixlore.dev>
References: <391992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391992/commits/91c40e3a44a2bd018453615ec3ec85626769e715
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/bin.nix         | 22 -------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index f6cbe2090694..f8476a2f1821 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -114,28 +114,6 @@ buildPythonPackage rec {
       mv "$f" "$(sed -E 's/(nv[0-9]+)\.0*([0-9]+)/\1.\2/' <<< "$f")"
     done
 
-    wheel unpack --dest unpacked ./*.whl
-    rm ./*.whl
-    (
-      cd unpacked/tensorflow*
-      # Adjust dependency requirements:
-      # - Relax flatbuffers, gast, protobuf, tensorboard, and tensorflow-estimator version requirements that don't match what we have packaged
-      # - The purpose of python3Packages.libclang is not clear at the moment and we don't have it packaged yet
-      # - keras and tensorlow-io-gcs-filesystem will be considered as optional for now.
-      # - numpy was pinned to fix some internal tests: https://github.com/tensorflow/tensorflow/issues/60216
-      sed -i *.dist-info/METADATA \
-        -e "/Requires-Dist: flatbuffers/d" \
-        -e "/Requires-Dist: gast/d" \
-        -e "/Requires-Dist: keras/d" \
-        -e "/Requires-Dist: libclang/d" \
-        -e "/Requires-Dist: protobuf/d" \
-        -e "/Requires-Dist: tensorboard/d" \
-        -e "/Requires-Dist: tensorflow-estimator/d" \
-        -e "/Requires-Dist: tensorflow-io-gcs-filesystem/d" \
-        -e "s/Requires-Dist: numpy (.*)/Requires-Dist: numpy/"
-    )
-    wheel pack ./unpacked/tensorflow*
-
     popd
   '';
 
