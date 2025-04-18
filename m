From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuda-modules: fix `sort` predicate stability
Date: Fri, 18 Apr 2025 22:01:42 +0000
Message-ID: <368366.c2816262572@nixpkgs.nixlore.dev>
In-Reply-To: <368366@nixpkgs.nixlore.dev>
References: <368366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368366#issuecomment-2816262572
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying eval fix as:

```diff
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -354,7 +354,7 @@ buildPythonPackage rec {
     ''
     + lib.optionalString (cudaSupport && cudaPackages ? cudnn) ''
       export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include
-      export CUDNN_LIB_DIR=${cudnn.lib}/lib
+      export CUDNN_LIB_DIR=${lib.getLib cudnn}/lib
     ''
     + lib.optionalString rocmSupport ''
       export ROCM_PATH=${rocmtoolkit_joined}
```

I'm not sure if existing `export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include` is correct (I would normally expect `${lib.getDev cudnn}/include`). But I'm leaving it as is as it does not cause eval problems for now.
