From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: improve the handling of cuda_compat
Date: Thu, 04 Jul 2024 20:32:33 +0000
Message-ID: <273797.c2209538218@nixpkgs.nixlore.dev>
In-Reply-To: <273797@nixpkgs.nixlore.dev>
References: <273797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273797#issuecomment-2209538218
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SomeoneSerge sorry if my memory has become fuzzy, but why does LD_FALLBACK_PATH work but not LD_LIBRARY_PATH for the cuda_compat use-case?

Because of the priorities. In case of jetson, there was an older `libcuda.so` deployed in the location exposed by `LD_{LIBRARY,FALLBACK}_PATH`, which didn't work with our cudart; with FALLBACK we were still loading the cuda_compat, but with LIBRARY we were loading the old driver. https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511763071
