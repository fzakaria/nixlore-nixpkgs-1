From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add generateHostKeys setting
Date: Thu, 19 Jun 2025 12:22:42 +0000
Message-ID: <418136.c2987908504@nixpkgs.nixlore.dev>
In-Reply-To: <418136@nixpkgs.nixlore.dev>
References: <418136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418136#issuecomment-2987908504
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but does want to have SSH host keys configured for some other reason (e.g. they're used for host identification in some other way)
> 
> What exactly would be the reason for doing so? I'm reluctant to add another option without a very good justification on why it is needed. If it's a very niche use case this can still be done via some extra systemd service instead.

Personally, I use these keys when I want to have systemd units that connect over SSH as a client to some other system. I could well believe there are other use cases, too.

There's obviously lots of other ways I could generate these keys, but when there's already code for generating keys automatically, it seemed odd to me to have to duplicate that code elsewhere just because the existing code can only be accessed by enabling the whole SSH daemon.
