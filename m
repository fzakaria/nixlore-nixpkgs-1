From: "ericukk" <ericukk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom: not notifying with enableNotifications
Date: Sat, 24 Jan 2026 18:37:29 +0000
Message-ID: <374959.c3795325503@nixpkgs.nixlore.dev>
In-Reply-To: <374959@nixpkgs.nixlore.dev>
References: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959#issuecomment-3795325503
X-GitHub-Login: ericukk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I suspected, simply adding
>
> {
>   systemd.services.earlyoom.serviceConfig.User = "<username>";
> }
>
> fixes the issue.

Just wanted to add that this was working well until 25.11 update. After that, it was somehow messing with $HOME and defaulting it to `/`.
This means that my shell was starting at root, and some services that wanted to access `~/.local` were failing because they were actually trying to access `/.local`.
Removing it solved this issue.
