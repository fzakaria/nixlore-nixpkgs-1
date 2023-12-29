From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Fri, 29 Dec 2023 13:22:25 +0000
Message-ID: <269548.c1872083978@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1872083978
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if slapping `-DLIBCXX_LIBCPPABI_VERSION=2`, like we did up to libcxx 10, would solve the issue. That would modify the suffix of `_LIBCPP_ABI_NAMESPACE` and effectively implement a suggestion from the discussion in https://groups.google.com/g/llvm-dev/c/6ZZ0FjiueDY .
