From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: build correctly with clang (on FreeBSD)
Date: Tue, 04 Jun 2024 20:01:01 +0000
Message-ID: <317214.c2148321346@nixpkgs.nixlore.dev>
In-Reply-To: <317214@nixpkgs.nixlore.dev>
References: <317214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317214#issuecomment-2148321346
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be safe to remove the `isDarwin` condition. See:

https://github.com/boostorg/build/blob/efbf6ce59b4023f7adc9be2fc3875d371c7f52c6/src/tools/clang.jam#L5-L6

The `clang` toolset will automatically pick `clang-darwin` on darwin - which is also the same thing that is picked by default without toolset. So, yes that would be a rebuild, so would need to go into staging.

Also note https://github.com/boostorg/build/issues/249
