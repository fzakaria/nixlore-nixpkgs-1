From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes break emacs-macport build
Date: Thu, 12 Sep 2024 19:27:15 +0000
Message-ID: <331583.c2347077119@nixpkgs.nixlore.dev>
In-Reply-To: <331583@nixpkgs.nixlore.dev>
References: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583#issuecomment-2347077119
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@citrusmunch That's very similar to what I have in my own config:
```
emacs29MacPort = pkgs.emacs29-macport.overrideAttrs (o: {
  configureFlags = o.configureFlags ++ [
    "CFLAGS=-DMAC_OS_X_VERSION_MAX_ALLOWED=101201"
    "CFLAGS=-DMAC_OS_X_VERSION_MIN_REQUIRED=101201"
  ];
});
```
Note that I needed both `MIN` and `MAX` for this to work on both `aarch64` and `x86_64`.
