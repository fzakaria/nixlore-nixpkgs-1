From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix: declares dep on olm as optional but depends unconditionally
Date: Sun, 22 Dec 2024 13:49:20 +0000
Message-ID: <336052.c2558463250@nixpkgs.nixlore.dev>
In-Reply-To: <336052@nixpkgs.nixlore.dev>
References: <336052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336052#issuecomment-2558463250
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue was about `mautrix`, i.e. the Python library and thus `mautrix-signal` (and probably whatsapp, too) still have that requirement.

That said, I think an Olm implementation is still required for `mautrix-signal`? When I remove `olm` from `buildInputs`, I get
```
Building subPackage ./cmd/mautrix-signal
# maunium.net/go/mautrix/crypto/libolm
vendor/maunium.net/go/mautrix/crypto/libolm/account.go:4:11: fatal error: olm/olm.h: No such file or directory
    4 | // #include <olm/olm.h>
      |           ^~~~~~~~~~~
compilation terminated.
```
So the only alternative you have is `withGoolm = true;`, but I don't know about the state of that in terms of stability.
