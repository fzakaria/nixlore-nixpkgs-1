From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/printers: fix empty ppdOptions
Date: Tue, 20 Feb 2024 20:50:57 +0000
Message-ID: <290240.c1955061945@nixpkgs.nixlore.dev>
In-Reply-To: <290240@nixpkgs.nixlore.dev>
References: <290240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290240#issuecomment-1955061945
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already an improvement, but the command can still break if any of the values contain single quotes.
I think the proper way to handle this would be to wrap everything in `lib.escapeShellArg`, or perhaps building the command using `lib.cli.toGNUCommandLine`.
