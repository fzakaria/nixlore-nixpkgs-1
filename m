From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Fri, 19 Apr 2024 20:34:54 +0000
Message-ID: <305391.c2067250415@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2067250415
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl with the Rustls support currently does not build:
```
curl> checking for rustls options with pkg-config... found
curl> configure: pkg-config: SSL_LIBS: "-lrustls"
curl> configure: pkg-config: SSL_LDFLAGS: "-L/nix/store/d6gw39pnrbyap9dhpkbm6z9n82jkll4h-rustls-ffi-0.13.0/lib"
curl> configure: pkg-config: SSL_CPPFLAGS: "-I/nix/store/d6gw39pnrbyap9dhpkbm6z9n82jkll4h-rustls-ffi-0.13.0/include"
curl> configure: detected rustls
curl> configure: Added /nix/store/d6gw39pnrbyap9dhpkbm6z9n82jkll4h-rustls-ffi-0.13.0/lib to CURL_LIBRARY_PATH
curl> configure: error: TLS not detected, you will not be able to use HTTPS, FTPS, NTLM and more.
curl> Use --with-openssl, --with-gnutls, --with-wolfssl, --with-mbedtls, --with-schannel, --with-secure-transport, --with-amissl, --with-bearssl or --with-rustls to address this.
```

From my understanding this is supposed to have been fixed (https://github.com/curl/curl/issues/13200) so it will require some troubleshooting.
