From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` requires too strict assertions.
Date: Fri, 17 Jan 2025 15:57:36 +0000
Message-ID: <370825.c2598669515@nixpkgs.nixlore.dev>
In-Reply-To: <370825@nixpkgs.nixlore.dev>
References: <370825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370825#issuecomment-2598669515
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this because I have similar feelings, but after checking locally with an overridden module, the underlying lego binary requires the --email flag.  There is no way to bypass that flag.  If it's not set, lego will not work.

However... I wrote a patch to allow passing the value by environment variable instead of flag, and it's been merged into master:
https://github.com/go-acme/lego/pull/2398#event-15897609710

Starting with the next release, these checks should be loosened so that an email can be passed by environment variable (which can be sops protected), instead of forcing the value in the config
