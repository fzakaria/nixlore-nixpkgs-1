From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Thu, 27 Feb 2025 17:34:15 +0000
Message-ID: <384740.c2688650374@nixpkgs.nixlore.dev>
In-Reply-To: <384740@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#issuecomment-2688650374
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bellackn I haven't used desktop Linux in a while, but I grepped nixpkgs and it looks like most packages use a special `desktopItems` argument to `stdenv.mkDerivation`, like this:

https://github.com/NixOS/nixpkgs/blob/6caa7442e925dd59faa005c87bbc10684b4b5418/pkgs/games/minecraft/default.nix#L145

Then this [setup hook](https://nixos.org/manual/nixpkgs/unstable/#ssec-setup-hooks) will copy them to the output directory:

https://github.com/NixOS/nixpkgs/blob/6caa7442e925dd59faa005c87bbc10684b4b5418/pkgs/build-support/setup-hooks/copy-desktop-items.sh

The only difference I can see is this hook sets the file mode to 444. Maybe that's important?
