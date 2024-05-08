From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FIDO2 fails on firefox
Date: Wed, 08 May 2024 23:16:02 +0000
Message-ID: <292134.c2101648164@nixpkgs.nixlore.dev>
In-Reply-To: <292134@nixpkgs.nixlore.dev>
References: <292134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292134#issuecomment-2101648164
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ThePinkUnicorn6, 

Could you check if on your configuration.nix you have libu2f-host on your udev rules?

```
    udev = {
      packages = with pkgs; [ libfido2 fuse ];
    };
```

libfido has a lot of udev rules for fido2/webauthn hardware under `/etc/udev/rules.d/70-u2f.rules`
