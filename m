From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python312Packages.linien-common: explain how to use with numpy_1
Date: Tue, 22 Apr 2025 10:30:29 +0000
Message-ID: <400799.patch.6b9b06e4e2e4@nixpkgs.nixlore.dev>
In-Reply-To: <400799@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799/commits/6b9b06e4e2e4669d201506ff6f936af7df256d8f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/linien-common/default.nix  | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index 518e211fde16..9b0d79059222 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -56,5 +56,33 @@ buildPythonPackage rec {
       fsagbuya
       doronbehar
     ];
+    # Numpy 2 is not supported yet, because the server linien, (installed on the
+    # RedPitaya) must use the same Numpy version as the client (installed with
+    # Nix). The server linien is bound to use Numpy 1 because Numpy maintainers
+    # don't distribute pre-built wheels for the armv7l architecture of
+    # RedPitaya, and it is unfeasible to build it natively there - something
+    # that `pip install numpy` naively tries to do. Hence, we are bound to use
+    # on the server the preinstalled Numpy 1 sourced in the .deb package that
+    # comes with the RedPitaya OS. See also:
+    #
+    # - https://github.com/linien-org/linien/commit/ebbb2276b500a18826d11893bb43699b65692c5e
+    # - https://github.com/linien-org/linien/issues/377
+    #
+    # To evaluate this package with python3.withPackages, use:
+    #
+    # pythonEnv = python3.override {
+    #   packageOverrides = self: super: {
+    #     numpy = super.numpy_1;
+    #   };
+    # }.withPackages(ps: {
+    #   ps.linien-common
+    #   # Other packages...
+    # });
+    #
+    # NOTE that the above Python environment will use Numpy 1 throughout all
+    # packages wrapped there, and this may trigger rebuilds for dependencies
+    # that depend on Numpy too. Be ready to also add more `packageOverrides` to
+    # make sure these other dependencies do build with numpy_1.
+    broken = lib.versionAtLeast numpy.version "2";
   };
 }
