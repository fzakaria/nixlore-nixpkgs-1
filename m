From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-sysusers: silently ignores password and hashedPassword
Date: Sat, 27 Apr 2024 07:37:58 +0000
Message-ID: <307159.c2080401826@nixpkgs.nixlore.dev>
In-Reply-To: <307159@nixpkgs.nixlore.dev>
References: <307159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307159#issuecomment-2080401826
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the default UID of users does not start at 1000 and often results in an UID < 1000. `systemd-sysusers` doesn't really implement a distinction for `isSystemUser` or `isNormalUser` since it's intended to be used only for system users.

One option is to run systemd-sysusers twice; once for "normal" users and once for "system" users. In each call set the range of allowed UID/GID values via the `r` line option. I *think* just setting the `r` line type once will restrict all (dynamic) UID/GID allocations.
