From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: init at 1.6.1
Date: Sun, 03 Nov 2024 16:41:10 +0000
Message-ID: <350284.c2453490877@nixpkgs.nixlore.dev>
In-Reply-To: <350284@nixpkgs.nixlore.dev>
References: <350284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350284#issuecomment-2453490877
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It compiles now. 👍
on KDE wayland it crashes unless I set the `GSK_RENDERER` var:

```shell
❯ ./result/bin/turnon
[INFO  turnon] Initializing gettext with locale directory /usr/share/locale

(turnon:145339): Gtk-WARNING **: 20:09:03.230: Unknown key gtk-modules in /home/mk/.config/gtk-4.0/settings.ini
[INFO  turnon::app::imp] Loading devices synchronously
Gdk-Message: 20:09:03.511: Error 71 (Protocol error) dispatching to Wayland display.
```

```shell
❯ GSK_RENDERER=gl ./result/bin/turnon
[INFO  turnon] Initializing gettext with locale directory /usr/share/locale
```
