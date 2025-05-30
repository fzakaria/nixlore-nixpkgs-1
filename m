From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Fri, 30 May 2025 06:01:34 +0000
Message-ID: <411966.c2921318005@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#issuecomment-2921318005
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As discussed, it would be good to `assert lib.warnIf` toward the start of this file with an eval warning. Make the message something like:
> 
> ```
> You are changing the Postgres block size from its default! Note that this will break disk compatibility with existing databases, and will disable the regression test suite.
> 
> If this breaks, do not report a bug in nixpkgs.
> ```
> 
> Or add some other suitable creatively dire things.

I don't really mind any changes, but from my perspective, any person willing to tune the options is likely aware of what they are doing. This is a fairly complex thing to begin with, and new people don't really touch that. That's how it looks to me. I only tune options if I know I need to change something. The same assertion argument could be made for any other options, e.g., systemdSupport to false: don't be surprised if systemd integration stops working. I believe the current comment documentation is enough, as it's already "mysterious" enough that even if by accident, people will go through the source to see what it does.
