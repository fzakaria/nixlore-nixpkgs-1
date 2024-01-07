From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 07 Jan 2024 22:51:07 +0000
Message-ID: <279434.c1880204312@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-1880204312
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me just fine here (GNOME Wayland session, same nixos-unstable version).

Though note that the syntax is actually as follows:
```shell
gdbus call --session --dest org.freedesktop.portal.Desktop --object-path /org/freedesktop/portal/desktop --method org.freedesktop.portal.OpenURI.OpenFile --timeout 5 '' 3 '{"ask": <true>}' 3<~/foo.html
```
The `3` is a file descriptor number and you need to redirect the file to that file descriptor. `~/foo.html` is a file path.
