From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing glib-networking dependency
Date: Sat, 21 Sep 2024 17:20:10 +0000
Message-ID: <315104.c2365259221@nixpkgs.nixlore.dev>
In-Reply-To: <315104@nixpkgs.nixlore.dev>
References: <315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315104#issuecomment-2365259221
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `GIO_MODULE_DIR` is not set anywhere treewide, but `glib-networking` is present in the tdesktop wrapper under `GIO_EXTRA_MODULES`. Could you double check this by running:
```bash
strings $(which telegram-desktop) | grep GIO_EXTRA_MODULES
```

Edit: according to https://docs.gtk.org/gio/overview.html, `GIO_MODULE_DIR` would completed override the builtin module search paths, so `GIO_EXTRA_MODULES` seems to be a better choice.
