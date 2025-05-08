From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 19:38:30 +0000
Message-ID: <405305.c2864090222@nixpkgs.nixlore.dev>
In-Reply-To: <405305@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#issuecomment-2864090222
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the logs, some are caused by runner terminating too early causing missing logs (e.g. `SDL_mixer` which built successfully on aarch64 runner). `dosbox` is weird though with undefined symbols during linking and warnings like this:
```
ld: warning: ignoring file hardware/libhardware.a, building for macOS-x86_64 but attempting to link with file built for macOS-x86_64
```
Seems unrelated to this PR though.
