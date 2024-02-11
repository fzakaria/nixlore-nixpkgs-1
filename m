From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-azure-dcap-client: fix `gcc-13` build failure
Date: Sun, 11 Feb 2024 14:57:46 +0000
Message-ID: <287891.c1937777698@nixpkgs.nixlore.dev>
In-Reply-To: <287891@nixpkgs.nixlore.dev>
References: <287891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287891#issuecomment-1937777698
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, still failing due to other missing headers:
```
       > local_cache.cpp:231:16: error: 'runtime_error' is not a member of 'std'
       >   231 |     throw std::runtime_error("No cache location was found. Please define one of the following environment variables to enable caching: " + environment_variable_list);
       >       |                ^~~~~~~~~~~~~
       > local_cache.cpp:231:16: note: 'std::runtime_error' is defined in header '<stdexcept>'; did you forget to '#include <stdexcept>'?
       > make: *** [Makefile:37: local_cache.o] Error 1
       > make: Leaving directory '/build/source/src/Linux'
```
