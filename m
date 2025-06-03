From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Tue, 03 Jun 2025 07:02:26 +0000
Message-ID: <413332.c2933796708@nixpkgs.nixlore.dev>
In-Reply-To: <413332@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#issuecomment-2933796708
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @de11n i successfully verified that this PR solves the issue. I was fearing that pyopenssl 24.2.1 (used by nixos 24.11) is not compatible to nixos 25.05 (openssl 3.4.1 vs openssl 3.3.3). However the gsutil works, the tests are simply failing.

openssl 3.4 was released in october 2024: https://lwn.net/Articles/995098/
pyopenssl was released in november 2024: https://pypi.org/project/pyOpenSSL/

```
Removed the deprecated OpenSSL.crypto.sign and OpenSSL.crypto.verify. cryptography.hazmat.primitives.asymmetric’s signature APIs should be used instead.
```

-> conclusion: pyopenssl 24.2.1 (wrapper around openssl lib) should still work with openssl 3.4
