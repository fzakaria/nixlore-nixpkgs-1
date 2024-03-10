From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: 1.4.0 -> 1.5.0
Date: Sun, 10 Mar 2024 04:13:37 +0000
Message-ID: <291734.c1987063621@nixpkgs.nixlore.dev>
In-Reply-To: <291734@nixpkgs.nixlore.dev>
References: <291734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291734#issuecomment-1987063621
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bizarrely, the hash I had for tag v1.5.0 of kikit was no longer working:

```
$ nix build .#kikit
error: hash mismatch in fixed-output derivation '/nix/store/5ihn1j1sqdibzwqpz0jxmzj1jxckmir3-source.drv':
         specified: sha256-ZKbBuWLynmhXtFtISm8WKyRRrB3EuBSMClL2v/C3yH4=
            got:    sha256-f8FB6EEy9Ch4LcMKd9PADXV9QrSb7e22Ui86G6AnQKE=
error: 1 dependencies of derivation '/nix/store/f1hi0ad821w7qqysgzixy3wyf9y2gca6-kikit-1.5.0.drv' failed to build
```

I assume that upstream must have moved the `v1.5.0` tag. I didn't immediately see anything sketchy with what it's currently pointing at, so I updated the hash in this PR.
