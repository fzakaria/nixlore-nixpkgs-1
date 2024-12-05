From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixfmt 'pkgs/development/python-modules/tensorflow/default.nix'
Date: Thu, 05 Dec 2024 20:31:47 +0000
Message-ID: <362195.patch.56944bc79edd@nixpkgs.nixlore.dev>
In-Reply-To: <362195@nixpkgs.nixlore.dev>
References: <362195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362195/commits/56944bc79edd7db22b0d86b4f76d3489875eac0e
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix            | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index fc9774807b1f..19dce19924e4 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -521,16 +521,8 @@ let
     fetchAttrs = {
       sha256 =
         {
-          x86_64-linux =
-            if cudaSupport then
-              lib.fakeHash
-            else
-              lib.fakeHash;
-          aarch64-linux =
-            if cudaSupport then
-              lib.fakeHash
-            else
-              lib.fakeHash;
+          x86_64-linux = if cudaSupport then lib.fakeHash else lib.fakeHash;
+          aarch64-linux = if cudaSupport then lib.fakeHash else lib.fakeHash;
           x86_64-darwin = lib.fakeHash;
           aarch64-darwin = lib.fakeHash;
         }
