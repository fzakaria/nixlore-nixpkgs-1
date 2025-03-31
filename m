From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.plugins.addPlugins
Date: Mon, 31 Mar 2025 11:25:22 +0000
Message-ID: <394070.c2765939514@nixpkgs.nixlore.dev>
In-Reply-To: <394070@nixpkgs.nixlore.dev>
References: <394070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394070#issuecomment-2765939514
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That will most probably be caused by me, as I did most of the last backports. It was no bad intention, but it is difficult to check for every plugin + IDE combination. However, I will try my best to include more plugins into my tests to mitigate. Could you please try [#393659](https://github.com/NixOS/nixpkgs/pull/393659)? I hope this fixes the problems currently arising with the plugins.

I tried `github:nixos/nixpkgs/51ffe398fa6063f87c0bf1d7639c14b9a6735e57` and `github:JuliusFreudenberger/nixpkgs/backport-389747` as a flake nixpkgs.url input. The error is still there.
```
error: Jetbrains IDEs with build 243.25659.59 are not in nixpkgs. Try update_plugins.py with --with-build?
```
Also, idk the root of the problem is the same, but copilot for pycharm-professional builds just fine, but it doesn't work. When I open pycharm, it logs this:
```
WARN - #copilot - [certificates] Failed to parse certificate ACCVRAIZ1
 Error: error:0480006C:PEM routines::no start line
    at new X509Certificate (node:internal/crypto/x509:119:21)
    at /snapshot/copilot-client/lib/src/network/certificateReaders.ts:79:36
    at Array.filter (<anonymous>)
    at Yfe.removeExpiredCertificates (/snapshot/copilot-client/lib/src/network/certificateReaders.ts:77:32)
    at Yfe.getAllRootCAs (/snapshot/copilot-client/lib/src/network/certificateReaders.ts:68:38)
    at $1e.createSecureContext (/snapshot/copilot-client/lib/src/network/certificates.ts:47:23) {
  opensslErrorStack: [
    'error:0688010A:asn1 encoding routines::nested asn1 error',
    'error:06800066:asn1 encoding routines::bad object header',
    'error:0680009B:asn1 encoding routines::too long'
  ],
  library: 'PEM routines',
  reason: 'no start line',
  code: 'ERR_OSSL_PEM_NO_START_LINE'
}
```
