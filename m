From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3{9,10}: build python3{9,10}-doc error
Date: Mon, 10 Feb 2025 00:57:48 +0000
Message-ID: <380291.c2646707570@nixpkgs.nixlore.dev>
In-Reply-To: <380291@nixpkgs.nixlore.dev>
References: <380291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380291#issuecomment-2646707570
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can repro/bisect with:

```console
nix build .#python310.doc
```

The `doc` property comes from here: https://github.com/NixOS/nixpkgs/blob/a79cfe0ebd24952b580b1cf08cd906354996d547/pkgs/development/interpreters/python/cpython/default.nix#L620

Think this might be what broke it (maybe the Sphinx update): https://github.com/NixOS/nixpkgs/pull/375144
