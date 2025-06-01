From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Sun, 01 Jun 2025 10:23:55 +0000
Message-ID: <412880.c2926981290@nixpkgs.nixlore.dev>
In-Reply-To: <412880@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#issuecomment-2926981290
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could look at the crane package for reference maybe.
It has 3 outputs total: out (the main/default one), crane, and gcrane.
The binaries are moved into their respective outputs and symlinks are added to `out`.
There are also completion files being generated but that may not be necessary.
Overall it just means by default if someone does `nix-shell -p crane` or installs it they'll get both, if someone only needs crane they can specify `crane.crane`

For other examples searching for `outputs =` should find a few things. :)
