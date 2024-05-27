From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: add libintl dependency on FreeBSD
Date: Mon, 27 May 2024 20:22:45 +0000
Message-ID: <313893.c2134013903@nixpkgs.nixlore.dev>
In-Reply-To: <313893@nixpkgs.nixlore.dev>
References: <313893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313893#issuecomment-2134013903
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EXCELLENT catch! I did some forensics and found that this is only because of the way the FreeBSD bootstrap tools work, and if I override it for just that one stdenv it works fine. 

It turns out that tzdata is doing quite a bit of self-configuration at build time through use of the `__has_include` macro, which I didn't know existed until today!
