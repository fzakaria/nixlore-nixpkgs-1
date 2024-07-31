From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv: system-wide config is in Nix store
Date: Wed, 31 Jul 2024 05:07:37 +0000
Message-ID: <329258.c2259667567@nixpkgs.nixlore.dev>
In-Reply-To: <329258@nixpkgs.nixlore.dev>
References: <329258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329258#issuecomment-2259667567
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is just the default path. Even NixOS's mpv package doesn't use that (again, see **FILES** section in mpv's manpage).

The real issue is that mpv's build wants the system config directory to be writable so it can install its `encoding-profiles.conf` file. That's really all it is, I believe. So I think it can be approached by just patching the build script to not install to that directory & instead installing `encoding-profiles.conf` ourselves with something in `/etc/static`.

EDIT: or alternatively convince mpv developers to bake that file into their binary? They already do it with their `input.conf`…
