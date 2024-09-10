From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: OpenSSL 1.1 is end of life
Date: Tue, 10 Sep 2024 08:40:15 +0000
Message-ID: <340954.c2340032887@nixpkgs.nixlore.dev>
In-Reply-To: <340954@nixpkgs.nixlore.dev>
References: <340954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340954#issuecomment-2340032887
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure if we need to wait for wechat-uos or we can just bump it up in here.

As far as I know, only `libuosdevicea.so` from https://github.com/NixOS/nixpkgs/blob/07a86f74421333e7fd379fbce416bf982523887e/pkgs/by-name/we/wechat-uos/package.nix#L240C53-L240C69 depends on OpenSSL 1.1. Seems like we may replace it with [stub implementation](https://aur.archlinux.org/cgit/aur.git/tree/libuosdevicea.c?h=wechat-universal) to completely remove `openssl_1_1` dependency.

I will try to fix that in the next PR when I have free time.
