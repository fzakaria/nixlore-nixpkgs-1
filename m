From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: clang-cl does not respect `/winsdkdir`
Date: Wed, 18 Dec 2024 17:55:33 +0000
Message-ID: <363719.c2551945378@nixpkgs.nixlore.dev>
In-Reply-To: <363719@nixpkgs.nixlore.dev>
References: <363719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363719#issuecomment-2551945378
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same issue while using clang-unwrapped in MSVC mode (with Windows tools from [msvc-wine](https://github.com/mstorsjo/msvc-wine)). I couldn’t figure out why environment variables like `INCLUDE` were being ignored instead of being automatically detected. It turns out the problem is related to that patch. Unfortunately, identifying the root cause of unwanted side effects from various Nix-oriented patches is quite complicated. I'm fairly certain [this issue](https://github.com/mstorsjo/msvc-wine/issues/56) is related.

For now, I’m forcing the use of the `INCLUDE` directories with the following wrapper:
`exec -a clang-cl ${llvmPackages_latest.clang-unwrapped}/bin/clang-cl /external:env:INCLUDE "$@"`
