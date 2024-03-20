From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: envsubst segfaults on startup
Date: Wed, 20 Mar 2024 08:01:56 +0000
Message-ID: <297339.c2008984428@nixpkgs.nixlore.dev>
In-Reply-To: <297339@nixpkgs.nixlore.dev>
References: <297339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297339#issuecomment-2008984428
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without deleting the store path I get
```
> nix build --rebuild .#envsubst
error: derivation '/nix/store/3a3m6g7km57scksjc3mdxcqwg35n4df0-envsubst-1.4.2.drv' may not be deterministic: output '/nix/store/cr7yw91iin64frbwaa8mq9j97b5y84lx-envsubst-1.4.2' differs
```

...And after deleting and rebuilding I also get your SHA256, and a working binary.

This is on a machine with ECC memory and ZFS raidz2, so it is pretty strange that this happened.
