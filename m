From: "calops" <calops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Thu, 01 Feb 2024 07:14:43 +0000
Message-ID: <264531.c1920651225@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1920651225
X-GitHub-Login: calops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I was mistaken in my explanation. It seems the `logseq` package already uses `electron_27`. However, `--ozone-platform-hint=auto` doesn't work on this version (it does work on `electron_28` though) and makes it fail at startup.

For now, replacing `--ozone-platform-hint=auto` with `--use-gl=desktop` fixes the behavior on wayland, but I don't know if it would make sense to make that change the default for everybody.
