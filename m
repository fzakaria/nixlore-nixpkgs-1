From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.cli.toGNUCommandLine: incorrect/inconsistent behavior
Date: Sun, 04 May 2025 19:36:00 +0000
Message-ID: <404121.c2849381917@nixpkgs.nixlore.dev>
In-Reply-To: <404121@nixpkgs.nixlore.dev>
References: <404121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404121#issuecomment-2849381917
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the current implementation of `toGNUCommandLine`, option arguments are always separate list elements.

False. You can customise this with the `optionValueSeparator` option.

```nix
lib.cli.toGNUCommandLine { optionValueSeparator = "="; } { in-place = ".bak"; }
# [ "--in-place=.bak" ]
```
```nix
lib.cli.toGNUCommandLine { optionValueSeparator = ""; } { i = ".bak"; }         
# [ "-i.bak" ]
```
