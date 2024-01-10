From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/34] cuda-modules/cuda/overrides: backendStdenv.cc is already part of nativeBuildInputs
Date: Wed, 10 Jan 2024 02:37:00 +0000
Message-ID: <279952.patch.3b629a2ad320@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/3b629a2ad3200a2f1934f4fc0f554de8f8f69bc5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 5c041b9d8a07..917271f80e66 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -204,8 +204,6 @@ filterAndCreateOverrides {
       # nvcc to use the fixed backend toolchain. Cf. comments in
       # backend-stdenv.nix
 
-      nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ backendStdenv.cc ];
-
       # TODO(@connorbaker): We should specify the spliced version of backendStdenv and cuda_cudart to use here.
       postPatch =
         (prevAttrs.postPatch or "")
