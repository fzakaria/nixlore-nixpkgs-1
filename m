From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Tue, 29 Oct 2024 13:15:50 +0000
Message-ID: <350085.c2444196137@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#issuecomment-2444196137
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ju1m it looks like I didn't do enough research: transmission 3 (which is the default for the module) still uses the old way of configuring umask (decimal number), while transmission 4 uses the new way (octal number as a string). Should I update the default package as well, or?

@diniamo, chances are that `nixos-25.05` (first NixOS stable release on which this PR will land) may indeed switch to `transmission_4` as default for `services.transmission`, which is currently blocked to `transmission_3` for `nixos-24.11`:
https://github.com/NixOS/nixpkgs/blob/b1669786f1bbfe932f865f188fb9268a55e1000b/nixos/doc/manual/release-notes/rl-2411.section.md?plain=1#L210-L212
But that would have to be discussed with people involved in https://github.com/NixOS/nixpkgs/pull/258058
