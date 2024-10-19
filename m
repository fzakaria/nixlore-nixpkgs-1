From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Sat, 19 Oct 2024 22:30:10 +0000
Message-ID: <273241.c2424248600@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-2424248600
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might actually want to not use `make install` because it copies over `scr/sysbox` (Bash script with a Sysbox CLI) which hardcodes the expected systemd unit files directory.

https://github.com/nestybox/sysbox/blob/ad23dca8b4c4a485eb74f63eb9dc704767f79003/scr/sysbox#L38-L39

That or we use it but just do an `rm -f $outdir/sysbox`.

I think GitLab Runner has a similar problem where the CLI has `install` and `uninstall` options that generate systemd unit files to the conventional location, so this might not be too big of a deal. While NixOS users won't use it, people using Nix on other Linux distros might.

Some of the stuff in there looks like sysbox config options which we can make into NixOS module options.
