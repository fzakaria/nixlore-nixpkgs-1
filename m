From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zeromq` package is missing optional features provided by other distributions
Date: Wed, 28 Aug 2024 23:14:24 +0000
Message-ID: <337508.c2316392802@nixpkgs.nixlore.dev>
In-Reply-To: <337508@nixpkgs.nixlore.dev>
References: <337508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337508#issuecomment-2316392802
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > About CurveZMQ, I'd say the best option is to provide an input flag as false that can be overridden by those who prefer it.
> 
> Since we depend on `libsodium` anyway I don't think there is any harm in enabling CurveZMQ by default - even without a flag. Are there negative side effects when enabling CurveZMQ?

Sorry, I was confusing the CurveCP protocol, which is supported by enabling `libsodium`,
with CurveZMQ, which is a CurveCP implementation but its a whole different library that depends on `libzmq`.

There is no flag related to CurveZMQ on ZeroMQ. But we do need to enable the flag to build with CurveCP support.


> > ```
> > override_dh_auto_configure:
> > 	dh_auto_configure -- --with-pgm --with-libsodium --with-norm=yes \
> > 		--with-libgssapi_krb5=yes --disable-Werror
> > ```
> 
> Is OpenPGM or NORM even present in `nixpkgs`? I don't think that we can enable these.

Yes, sure, if the flag doesn't apply to Nix then it will not be considered.
