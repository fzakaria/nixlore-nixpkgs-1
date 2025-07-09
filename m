From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: remove systemd and dbus dependencies
Date: Wed, 09 Jul 2025 18:10:10 +0000
Message-ID: <412935.c3053562006@nixpkgs.nixlore.dev>
In-Reply-To: <412935@nixpkgs.nixlore.dev>
References: <412935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412935#issuecomment-3053562006
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke building with `doCheck = false` because it can't find `dbus` during configuration:
```
> Run-time dependency dbus-1 found: NO (tried pkgconfig)
>
> meson.build:60:7: ERROR: Dependency "dbus-1" not found, tried pkgconfig
```
