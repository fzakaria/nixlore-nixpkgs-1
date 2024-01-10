From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/34] cuda-modules/generic-builders/manifest: use hostTarget autoAddCudaCompatRunpathHook
Date: Wed, 10 Jan 2024 02:36:45 +0000
Message-ID: <279952.patch.798c380ff134@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/798c380ff1346c75adc751f6a3e09e1c066d6213
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/cuda-modules/generic-builders/manifest.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 049c8936426d..0a3c65f28fc3 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -204,7 +204,12 @@ backendStdenv.mkDerivation (
     ++ lib.optionals (pname != "cuda_compat" && flags.isJetsonBuild) [
       # autoAddCudaCompatRunpath must appear AFTER autoAddDriverRunpath.
       # See its documentation in ./setup-hooks/extension.nix.
-      autoAddCudaCompatRunpath
+      # NOTE(@connorbaker): Because autoAddCudaCompatRunpath is in nativeBuildInputs, it tries to use toolchains
+      # from buildPlatform, but that's not what we want. We want to use our host/target toolchains!
+      # To overcome this, we access the `__spliced` attribute and choose the `hostTarget` attribute.
+      # In the case the `__spliced` attribute doesn't exist, we just use the hook directly (because we're not
+      # cross-compiling).
+      autoAddCudaCompatRunpath.__spliced.hostTarget or autoAddCudaCompatRunpath
     ];
 
     buildInputs =
