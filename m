From: "wlallemand" <wlallemand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Tue, 24 Oct 2023 17:17:41 +0000
Message-ID: <262401.c1777682576@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1777682576
X-GitHub-Login: wlallemand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Quite honestly migrating to any other SSL library for HAProxy will remove a lot of features, neither LibreSSL nor WolfSSL implement the ClientHello callback which allows to have a dual ECDSA/RSA certificate for a same domain  for example.
And a lot of reg-tests are not working.

With WolfSSL only 15/30 SSL tests are working when using the latest 2.9-dev and the latest wolfssl commit.
It is a totally different stack not based on OpenSSL but they developed an OpenSSL compatibility API that does not provide the whole Openssl features. We hope to have a better support for it, but it's still considered experimental for HAProxy.

If you don't care about the performances issues of OpenSSL/quicTLS 3.x (it could be enough for small setups):

* QUIC with a full-featured haproxy you should consider openssl with USE_QUIC_OPENSSL_COMPAT=1. This will allow you to use QUIC with a standard openssl library (without the quictls patchset). The only limitation is that it does not provide the 0-rtt feature for QUIC.
It was developed in version 2.9-dev but I backported it in 2.8 so it will be available in the next 2.8.4 version.

* If you want a full-featured HAProxy with a full-featured QUIC, quictls is the best choice.

For other libraries:

* Regarding boringSSL we don't really work on  it anymore, the API changes a lot and it's a rolling release cycle, we don't even build it on the per-push CI.

* There is also the choice of AWSLC, but it's not in a release version yet, I'll probably backport the build fixes in 2.8 for it. We recently fixes the issue of QUIC for it, but it lacks some ciphers for QUIC.

Regards,
