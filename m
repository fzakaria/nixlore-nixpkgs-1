From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-sysusers: silently ignores password and hashedPassword
Date: Sun, 09 Jun 2024 06:00:30 +0000
Message-ID: <307159.c2156336032@nixpkgs.nixlore.dev>
In-Reply-To: <307159@nixpkgs.nixlore.dev>
References: <307159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307159#issuecomment-2156336032
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the default UID of users does not start at 1000 and often results in an UID < 1000. `systemd-sysusers` doesn't really implement a distinction for `isSystemUser` or `isNormalUser` since it's intended to be used only for system users.

This affects even manually specified uids: They are ignored and instead a random uid <1000 is assigned.
