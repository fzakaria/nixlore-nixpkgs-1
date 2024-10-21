From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: remove all `/usr/` prefixes to fix install dirs
Date: Mon, 21 Oct 2024 19:55:47 +0000
Message-ID: <350268.r2383185786@nixpkgs.nixlore.dev>
In-Reply-To: <350268@nixpkgs.nixlore.dev>
References: <350268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350268#pullrequestreview-2383185786
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on my system. Tested with this overlay
```nix
tlp = prev.tlp.overrideAttrs (old: {
  postPatch = ''
    substituteInPlace Makefile --replace-fail ' ?= /usr/' ' ?= /'
  '';
  makeFlags = [
    "TLP_NO_INIT=1"
    "TLP_WITH_ELOGIND=0"
    "TLP_WITH_SYSTEMD=1"

    "DESTDIR=${placeholder "out"}"
  ];
});
```

Reviewed-by: MithicSpirit <MithicSpirit@users.noreply.github.com>
