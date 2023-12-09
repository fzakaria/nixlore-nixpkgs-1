From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libnvidia-pkcs11.so` missing RPATH entry for `libcrypto.so.1.1`
Date: Sat, 09 Dec 2023 10:35:52 +0000
Message-ID: <273064.c1848365871@nixpkgs.nixlore.dev>
In-Reply-To: <273064@nixpkgs.nixlore.dev>
References: <273064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273064#issuecomment-1848365871
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That library is an internal compatibility layer for openssl1.1. Since we link openssl3 into the nvidia driver it never gets used and is meant to fail to load. Since NixOS makes sure that openssl3 is always available this library is functionally useless.

We could probably just remove that file (like we do with `libnvidia-gtk2`) to regain some disk space and satisfy the checks you mentioned.
