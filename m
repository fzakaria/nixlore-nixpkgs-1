From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 20:03:13 +0000
Message-ID: <406668.c2877805960@nixpkgs.nixlore.dev>
In-Reply-To: <406668@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#issuecomment-2877805960
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that normally packages on unsupported platform generate the exceptions that you can catch (and ignore) with `builtins.tryEval`. I ignore those. The problem here is that it's an uncatchable `null`-dereference error not guarded by any platform check.
