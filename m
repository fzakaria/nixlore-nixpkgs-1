From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bazel_6: 6.3.2 -> 6.4.0
Date: Thu, 26 Oct 2023 06:30:16 +0000
Message-ID: <262238.c1780492130@nixpkgs.nixlore.dev>
In-Reply-To: <262238@nixpkgs.nixlore.dev>
References: <262238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262238#issuecomment-1780492130
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The sha for jaxlib aarch64-linux `sha256-59rv/3RjD8pnveBDZ33xZoNQxLmnhMocsKMgVfYoO70=`

Thank you @jacobfoard.



> Trying to get the envoy build to run but hitting this error

On x86_64-linux, I tried to rebuild envoy on current master (commit 295324df05ab13710f7ded9b4f432de5e97ca3e2) and it failed in a similar way:
```
error: builder for '/nix/store/nk4rx74di8rzfk2w3gmmfh6bz9yhpylz-envoy-1.27.1-deps.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: /build/source/WORKSPACE:25:25: fetching go_repository rule //external:com_github_lyft_protoc_gen_star: Traceback (most recent call last):
       >     File "/build/output/external/bazel_gazelle/internal/go_repository.bzl", line 256, column 17, in _go_repository_impl
       >            fail("failed to fetch %s: %s" % (ctx.name, result.stderr))
       > Error in fail: failed to fetch com_github_lyft_protoc_gen_star: fetch_repo: github.com/lyft/protoc-gen-star/v2@v2.0.1: GOPROXY list is not the empty string, but contains no entries
```
I am adding a workaround...
