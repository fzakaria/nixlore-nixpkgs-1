From: "kleifgch" <kleifgch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud-Client did not start: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Date: Sat, 11 Jan 2025 01:31:38 +0000
Message-ID: <368365.c2584985950@nixpkgs.nixlore.dev>
In-Reply-To: <368365@nixpkgs.nixlore.dev>
References: <368365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368365#issuecomment-2584985950
X-GitHub-Login: kleifgch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is some progress. The errors with `QGuiApplication` and `nextcloud.gui.application` are non-fatal bugs in Nextcloud, so we can ignore them for now. Just to be clear: Does `nixGL nextcloud` actually exit after the output you reported? If it keeps running, is there some behavior you expect but do not observe?

If there is still some problem, i would next take care of the module loading failure. Things to try:
- It seems that xapp is specific to Linux Mint/Cinnamon. According to [this](https://docs.gtk.org/gtk3/running.html#environment-variables) the system is probably configured to include the module via the environment variables `GTK3_MODULES`, `GTK_MODULES` or a GTK setting called `gtk-modules`. You could try to find out which of those settings is responsible and (temporarily) disable it. Or...
- ... you explicitly include the system libs in the search path. To do this, make sure that `libxapp1` is still installed. IIUC, this should install a file at `/usr/lib/x86_64-linux-gnu/gtk-3.0/modules/libxapp-gtk3-module.so` (verify this). Then try to launch Nextcloud with something like `env GTK_PATH=/usr/lib/x86_64-linux-gnu nixGL nextcloud`.
