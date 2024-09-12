From: "citrusmunch" <citrusmunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes break emacs-macport build
Date: Thu, 12 Sep 2024 18:50:17 +0000
Message-ID: <331583.c2347011164@nixpkgs.nixlore.dev>
In-Reply-To: <331583@nixpkgs.nixlore.dev>
References: <331583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331583#issuecomment-2347011164
X-GitHub-Login: citrusmunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above worked for me! I also wanted to share the snippet from my config since it took me (nix amateur) quite a while to figure out where to actually set those flags. Using lix and nix-darwin with flakes.

- macOS `12.7.5`
- lix `2.91.0`
- nix-darwin: `24.11.20240911.159be5d+darwin4.a0e362a`

```nix
nixpkgs.overlays = [
  (self: super: {
    emacs-macport = super.emacs-macport.overrideAttrs (oldAttrs: {
      configureFlags = oldAttrs.configureFlags
                       ++ [ "CFLAGS=-DMAC_OS_X_VERSION_MAX_ALLOWED=101201" ];
    });
  })
];
```

I don't know if this is all best practice, but I do have a working emacs installation at the moment!
