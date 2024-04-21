From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: add `openssl_1_1` dependency
Date: Sun, 21 Apr 2024 15:17:34 +0000
Message-ID: <304581.c2068081376@nixpkgs.nixlore.dev>
In-Reply-To: <304581@nixpkgs.nixlore.dev>
References: <304581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304581#issuecomment-2068081376
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the rationale for this PR, to fix https://github.com/NixOS/nixpkgs/issues/301975.

That said, OpenSSL 1.1 is end-of-life and NixOS maintainers are actively trying to remove it from NixOS: https://github.com/NixOS/nixpkgs/issues/269713 . Adding more dependence on `openssl_1_1` would be creating work for ourselves.

I can appreciate the challenges in upgrading to a more recent OpenSSL, but until upstream is able to use a supported OpenSSL, we can't reasonably support the koreader plugins that rely on OpenSSL.

Per https://github.com/NixOS/nixpkgs/issues/269713#issuecomment-1969040203 , by adding a dependency on OpenSSL 1.1, there's risk the package will be removed as part of a bulk "remove all packages that depend on OpenSSL 1.1".

I'd suggest keeping this package, but if the plugins are relating to core functionality, it might be worth marking this package as broken.
