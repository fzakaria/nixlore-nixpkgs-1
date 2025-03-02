From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.qemu-user segfaults on startup on arm64
Date: Sun, 02 Mar 2025 01:11:07 +0000
Message-ID: <366902.c2692499968@nixpkgs.nixlore.dev>
In-Reply-To: <366902@nixpkgs.nixlore.dev>
References: <366902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366902#issuecomment-2692499968
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this FWIW; disabling PIE did indeed make the static build work on aarch64. This was with `9.2.0`.

The above change in overlay form if someone needs to get this working:
```nix
nixpkgs.overlays = [
  (final: prev: {
    qemu-user = prev.qemu-user.overrideAttrs (old: {
      configureFlags = old.configureFlags ++ [ "--disable-pie" ];     
    });
  })
];
```
