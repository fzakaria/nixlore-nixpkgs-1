From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use `--pipe` instead of `--pty`
Date: Mon, 23 Oct 2023 20:38:54 +0000
Message-ID: <262985.c1775983191@nixpkgs.nixlore.dev>
In-Reply-To: <262985@nixpkgs.nixlore.dev>
References: <262985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262985#issuecomment-1775983191
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `--scope`

> If a command is run as transient scope unit, it will be executed
> by systemd-run itself as parent process and will thus inherit the
> execution environment of the caller.

This is a big change. It seems to revert the environment cleaning behavior that was introduced in the original PR.
It's a smaller change compared to before, but is that what we want? Maybe add `env -i` into the `systemd-run` invocation as well?

> systemd-run itself as the parent process

Sounds risky. Might this defeat the original purpose of isolating the activation from the caller's lifetime?
