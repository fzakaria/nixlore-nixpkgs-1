From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedriver: doesn't work on KDE plasma - TLS/SSL support not available; install glib-networking
Date: Sun, 05 May 2024 13:27:41 +0000
Message-ID: <308666.c2094810520@nixpkgs.nixlore.dev>
In-Reply-To: <308666@nixpkgs.nixlore.dev>
References: <308666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308666#issuecomment-2094810520
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I just pushed a small branch which should fix your issue with `glib-networking`. I built the derivation locally and I get the right GIO_EXTRA_MODULES path set correctly by the `wrapGAppsHook3` script.

```
❯ strings result/bin/onedriver-launcher | grep GIO
GIO_EXTRA_MODULES
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/c8qxy21xzvz6m3lxggm5w0y2sj40ddyk-glib-networking-2.80.0/lib/gio/modules' \

❯ strings result/bin/onedriver | grep GIO
GIO_EXTRA_MODULES
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/r2b8ri3mv9py2k1pidnjf40y65zlfdwn-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/c8qxy21xzvz6m3lxggm5w0y2sj40ddyk-glib-networking-2.80.0/lib/gio/modules' \

```
