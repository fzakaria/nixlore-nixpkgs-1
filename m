From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing glib-networking dependency
Date: Sat, 21 Sep 2024 17:46:11 +0000
Message-ID: <315104.c2365266535@nixpkgs.nixlore.dev>
In-Reply-To: <315104@nixpkgs.nixlore.dev>
References: <315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315104#issuecomment-2365266535
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
strings $(which telegram-desktop) | grep GIO_EXTRA_MODULES                                                                  [1:35:50]
GIO_EXTRA_MODULES
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/6xd7halb89mlp2c44i6pb5hpmhi5d135-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/38linv3kvivyvv4qg58ydv3nhjj1z628-glib-networking-2.80.0/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/6xd7halb89mlp2c44i6pb5hpmhi5d135-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/38linv3kvivyvv4qg58ydv3nhjj1z628-glib-networking-2.80.0/lib/gio/modules' \
```

I was wrong, I misunderstood the cause of the error.

I figured it out, if Telegram starts automatically at system boot, the "TLS support is not available" error will appear. It will not appear if it is started from the icon or command line.

This should be a new problem, not related to your fix.

The autostart is added from the Telegram settings: Advanced -> Launch Telegram when system starts
