From: "jacobfoard" <jacobfoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel_6: 6.3.2 -> 6.4.0
Date: Wed, 25 Oct 2023 21:34:00 +0000
Message-ID: <262238.c1780087890@nixpkgs.nixlore.dev>
In-Reply-To: <262238@nixpkgs.nixlore.dev>
References: <262238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262238#issuecomment-1780087890
X-GitHub-Login: jacobfoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha for jaxlib aarch64-linux `sha256-59rv/3RjD8pnveBDZ33xZoNQxLmnhMocsKMgVfYoO70=`

Trying to get the envoy build to run but hitting this error

```
ERROR: An error occurred during the fetch of repository 'com_github_lyft_protoc_gen_star':
   Traceback (most recent call last):
        File "/build/output/external/bazel_gazelle/internal/go_repository.bzl", line 256, column 17, in _go_repository_impl
                fail("failed to fetch %s: %s" % (ctx.name, result.stderr))
Error in fail: failed to fetch com_github_lyft_protoc_gen_star: fetch_repo: github.com/lyft/protoc-gen-star/v2@v2.0.1: GOPROXY list is not the empty string, but contains no entries
ERROR: /build/source/WORKSPACE:25:25: fetching go_repository rule //external:com_github_lyft_protoc_gen_star: Traceback (most recent call last):
        File "/build/output/external/bazel_gazelle/internal/go_repository.bzl", line 256, column 17, in _go_repository_impl
                fail("failed to fetch %s: %s" % (ctx.name, result.stderr))
Error in fail: failed to fetch com_github_lyft_protoc_gen_star: fetch_repo: github.com/lyft/protoc-gen-star/v2@v2.0.1: GOPROXY list is not the empty string, but contains no entries
```

Which seems to be related to the go 1.21 sdk & bazel, but I didn't see an obvious fix at a quick glance.

https://github.com/bazelbuild/rules_go/issues/3665
