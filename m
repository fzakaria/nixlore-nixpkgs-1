From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 08 Mar 2024 08:51:33 +0000
Message-ID: <291705.c1985293437@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-1985293437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... not for CUDA though. The bazel step crashes with:
```
Analyzing: 2 targets (4 packages loaded, 0 targets configured)
Analyzing: 2 targets (10 packages loaded, 10 targets configured)
Analyzing: 2 targets (10 packages loaded, 10 targets configured)
Analyzing: 2 targets (10 packages loaded, 10 targets configured)
Analyzing: 2 targets (10 packages loaded, 10 targets configured)
Analyzing: 2 targets (37 packages loaded, 10 targets configured)
Analyzing: 2 targets (48 packages loaded, 220 targets configured)
Analyzing: 2 targets (63 packages loaded, 1097 targets configured)
Analyzing: 2 targets (63 packages loaded, 1097 targets configured)
INFO: Repository ml_dtypes instantiated at:
  /build/source/WORKSPACE:12:15: in <toplevel>
  /build/output/external/xla/workspace2.bzl:111:19: in workspace
  /build/output/external/tsl/workspace2.bzl:615:28: in workspace
  /build/output/external/tsl/workspace2.bzl:53:14: in _initialize_third_party
  /build/output/external/tsl/third_party/py/ml_dtypes/workspace.bzl:12:20: in repo
  /build/output/external/tsl/third_party/repo.bzl:136:21: in tf_http_archive
Repository rule _tf_http_archive defined at:
  /build/output/external/tsl/third_party/repo.bzl:89:35: in <toplevel>
ERROR: /build/source/jaxlib/cuda/BUILD:304:17: no such package '@tsl//tsl/cuda': BUILD file not found in directory 'tsl/cuda' of external repository @tsl. Add a BUILD file to a dire>
ERROR: Analysis of target '//jaxlib/tools:build_wheel' failed; build aborted: 
INFO: Elapsed time: 39.705s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (78 packages loaded, 1148 targets configured)
```
