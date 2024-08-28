From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zeromq` package is missing optional features provided by other distributions
Date: Wed, 28 Aug 2024 04:23:15 +0000
Message-ID: <337508.c2314218823@nixpkgs.nixlore.dev>
In-Reply-To: <337508@nixpkgs.nixlore.dev>
References: <337508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337508#issuecomment-2314218823
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can work on this tomorrow, but I'd rather follow what [Debian does](https://packages.debian.org/trixie/libzmq5):

```
override_dh_auto_configure:
	dh_auto_configure -- --with-pgm --with-libsodium --with-norm=yes \
		--with-libgssapi_krb5=yes --disable-Werror
```

Certainly we need to enable the flag to use `libsodium`. About CurveZMQ, I'd say the best option is to provide an input flag as `false` that can be overridden by those who prefer it.
