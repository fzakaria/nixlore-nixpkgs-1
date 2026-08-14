From: "mornepousse" <mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kicad's Python: "import ssl" -> libcrypto.so.3: version `OPENSSL_3.3.0' not found
Date: Fri, 14 Aug 2026 19:56:06 +0000
Message-ID: <357336.c5297562389@nixpkgs.nixlore.dev>
In-Reply-To: <357336@nixpkgs.nixlore.dev>
References: <357336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357336#issuecomment-5297562389
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works now on kicad 10.0.5 (x86_64-linux) — the closure only carries openssl
3.6.3 these days, so the version skew this issue describes is gone.

Ran it with kicad's own PYTHONPATH so it's the same environment the scripting
console gets, and did a real request rather than just importing the module:

```
pcbnew        : 10.0.5
ssl           : OpenSSL 3.6.3 9 Jun 2026
GET https://api.github.com/zen -> HTTP 200, cert verified
```

So `import ssl` and outgoing HTTPS both work from kicad's Python, which is what
the issue is about. Closable?

(I haven't tested the jlcpcb plugin itself — it's third-party, and out of scope
here anyway; it was just how the original reporter ran into this.)
