From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel_7: 7.4.0 -> 7.4.1
Date: Thu, 14 Nov 2024 01:04:06 +0000
Message-ID: <355723.c2475137143@nixpkgs.nixlore.dev>
In-Reply-To: <355723@nixpkgs.nixlore.dev>
References: <355723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355723#issuecomment-2475137143
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And looks like the marker hack is required for `buildBazelPackage` to work, removing that patch yields
```
error: builder for '/nix/store/rbjk3i01a5np4zi3s21w138agwrgn2ff-fcitx5-mozc-2.30.5544.102.drv' failed with exit code 1;
       last 10 log lines:
       >   /build/source/src/WORKSPACE.bazel:44:13: in <toplevel>
       > Repository rule http_archive defined at:
       >   /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:387:31: in <toplevel>
       > ERROR: /build/output/external/bazel_tools/tools/build_defs/repo/http.bzl:136:45: An error occurred during the fetch of repository 'bazel_skylib':
       >    Traceback (most recent call last):
       >     File "/build/output/external/bazel_tools/tools/build_defs/repo/http.bzl", line 136, column 45, in _http_archive_impl
       >           download_info = ctx.download_and_extract(
       > Error in download_and_extract: java.io.IOException: Error downloading [https://mirror.bazel.build/github.com/bazelbuild/bazel-skylib/releases/download/1.4.1/bazel-skylib-1.4.1.tar.gz, https://github.com/bazelbuild/bazel-skylib/releases/download/1.4.1/bazel-skylib-1.4.1.tar.gz] to /build/output/external/bazel_skylib/temp15662579802079223249/bazel-skylib-1.4.1.tar.gz: Unknown host: github.com
       > ERROR: Error computing the main repository mapping: no such package '@@bazel_skylib//': java.io.IOException: Error downloading [https://mirror.bazel.build/github.com/bazelbuild/bazel-skylib/releases/download/1.4.1/bazel-skylib-1.4.1.tar.gz, https://github.com/bazelbuild/bazel-skylib/releases/download/1.4.1/bazel-skylib-1.4.1.tar.gz] to /build/output/external/bazel_skylib/temp15662579802079223249/bazel-skylib-1.4.1.tar.gz: Unknown host: github.com
       > 
       For full logs, run 'nix-store -l /nix/store/rbjk3i01a5np4zi3s21w138agwrgn2ff-fcitx5-mozc-2.30.5544.102.drv'.
```
