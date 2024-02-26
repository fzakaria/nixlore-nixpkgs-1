From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal "No apps available" when opening links.
Date: Mon, 26 Feb 2024 09:06:04 +0000
Message-ID: <290370.c1963627185@nixpkgs.nixlore.dev>
In-Reply-To: <290370@nixpkgs.nixlore.dev>
References: <290370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290370#issuecomment-1963627185
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in addition to what's mentioned in 189851, you also need to make sure that `xdg-desktop-portal` is fully mime aware. in particular, **make sure that share/applications/mimeinfo.cache exists** (with entries for x-scheme-handler/http(s)) on one of the `$XDG_DATA_DIRS` paths. and make sure `xdg-desktop-portal` has in its environment `XDG_DATA_DIRS` which would let it find such a file (because if you haven't imported it to the systemd/dbus environment, it probably won't. and if you import it after it's already been started, it won't).
> 
> you can try `systemd --user status xdg-desktop-portal` to find the PID, and then `cat /proc/$THAT_PID/environ` to query its `XDG_DATA_DIRS`.

Thanks! I will be sure to try these!
