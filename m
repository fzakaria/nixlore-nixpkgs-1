From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Sun, 22 Sep 2024 19:01:48 +0000
Message-ID: <339614.c2366918544@nixpkgs.nixlore.dev>
In-Reply-To: <339614@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#issuecomment-2366918544
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7932bf565673e9192a18dcc4f23ad1c69644e437 `openssl: set default to openssl_3_3` broke `mumble` in staging as:

```
$ nix build --no-link github:NixOS/nixpkgs/staging#mumble -L
...
mumble> [ 97%] Built target mumble_autogen
mumble> make[2]: *** No rule to make target '/nix/store/kdazpap3bnl355f3nv7p01dpwad8c90w-openssl-3.3.2-dev/lib/libcrypto.so', needed by 'mumble'.  Stop.
mumble> make[2]: *** Waiting for unfinished jobs....
```
