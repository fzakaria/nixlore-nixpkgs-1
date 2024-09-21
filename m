From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing glib-networking dependency
Date: Sat, 21 Sep 2024 17:07:23 +0000
Message-ID: <315104.c2365255410@nixpkgs.nixlore.dev>
In-Reply-To: <315104@nixpkgs.nixlore.dev>
References: <315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315104#issuecomment-2365255410
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still had the "TLS support is not available" issue, which seemed to be due to the missing `GIO_MODULE_DIR` environment variable.

When I started from the terminal and set this environment variable manually, the problem was solved. For example:

```bash
GIO_MODULE_DIR=/nix/store/38linv3kvivyvv4qg58ydv3nhjj1z628-glib-networking-2.80.0/lib/gio/modules telegram-desktop
```

Same as here: https://github.com/NixOS/nixpkgs/issues/72579#issuecomment-549046678
