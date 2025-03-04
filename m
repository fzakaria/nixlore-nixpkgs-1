From: "karb94" <karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.3 -> 2.1.4
Date: Tue, 04 Mar 2025 21:01:18 +0000
Message-ID: <386437.c2698894417@nixpkgs.nixlore.dev>
In-Reply-To: <386437@nixpkgs.nixlore.dev>
References: <386437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386437#issuecomment-2698894417
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@b-rodrigues I think you're right. I can see that there is another `libxgboost.so` in `...-python3.12-xgboost-2.1.4/lib/python3.12/site-packages/xgboost/lib/` that is likely taking precedence over our compiled one. Looking at the build instructions it seems this one will get created when building the Python package if a `libxgboost.so` is not found in `/lib`. I'll see if we can give it higher precedence in the PATH otherwise I guess we could just delete the bad `libxgboost.so` post-build.

PD: I tried rebuilding the previous version with `cudaSupport` and the build failed so looks like this package hasn't had proper CUDA support for a while
