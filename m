From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.9.2 -> 2.9.3; Enable QUIC support
Date: Wed, 06 Dec 2023 16:26:41 +0000
Message-ID: <262401.c1843240583@nixpkgs.nixlore.dev>
In-Reply-To: <262401@nixpkgs.nixlore.dev>
References: <262401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262401#issuecomment-1843240583
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @wlallemand.

I tried OpenSSL with `USE_QUIC_OPENSSL_COMPAT=1` on 2.9.0 but it seems to not work properly with QUIC certificate auth.

I've enabled `limited-quic` in the `global` section, but my previously working testsuite (testing HTTP, HTTPS, HTTPS + Certificate Auth and QUIC + Certificate Auth) now fails on the last QUIC Cert Auth step.

The [curl call](https://github.com/NixOS/nixpkgs/commit/35f103fedbec73686ef0172d02506c1cc3d692f2#diff-e51a7ed4700ae4db102dd3782a22fbf5dea1aa88b3e7cc76dd485cfd7a6ba066R114) going to the [quic listener with verify required](https://github.com/NixOS/nixpkgs/commit/35f103fedbec73686ef0172d02506c1cc3d692f2#diff-e51a7ed4700ae4db102dd3782a22fbf5dea1aa88b3e7cc76dd485cfd7a6ba066R37) fails with the following:
```
curl: (55) sendmsg() returned -1 (errno 5); disable GSO
```
(Of course, I disabled GSO, but that didn't help.)

Meanwhile, the same tests run just fine with a haproxy compiled with quictls, which is the only difference between those runs.

Should I open an issue about this?
