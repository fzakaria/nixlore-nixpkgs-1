From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.sysusers.enable` breaks `hashedPasswordFile`
Date: Sat, 20 Jul 2024 16:58:04 +0000
Message-ID: <318365.c2241206362@nixpkgs.nixlore.dev>
In-Reply-To: <318365@nixpkgs.nixlore.dev>
References: <318365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318365#issuecomment-2241206362
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only happens when `mutableUsers = false` because we currently statically (i.e. at build time) generate /etc/passwd and friends. It cannot read a hashedPasswordFile from outside the Nix store in this scenario.
