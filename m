From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Thu, 13 Jun 2024 00:46:19 +0000
Message-ID: <319400.c2164149980@nixpkgs.nixlore.dev>
In-Reply-To: <319400@nixpkgs.nixlore.dev>
References: <319400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319400#issuecomment-2164149980
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Always add the `PROMPT` option to the generated extlinux.conf with default value set to `true` but allowing to disable the prompt completely.
> > 
> > That's what the changes implement, but what is the rationale behind the change? Is there a change of behaviour desired? Is this fixing a bug?
> 
> I have a Raspberry Pi which uses the serial 0 RX pin for a different purpose by remapping it after boot. The wiring for the pin is in a way that it is pulled to GND which triggers the key-press detection mechanism during boot and stops the timer. > Disabling the prompt solves the problem for me.

Right, so the intent here is to add a feature where it is possible to configure the `PROMPT` configuration for `extlinux-compatible` boot.

And the rationale for configuring `PROMPT` (not that the rationale is required here) is to work around an issue with a "spurious input" making the boot stop.

This helps understand what the expectations are here.

 - The current behaviour is not buggy
 - This should keep the observable behaviour by default
 - This allows further configuring the behaviour.
