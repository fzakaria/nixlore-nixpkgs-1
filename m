From: "ninjarai4" <ninjarai4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: added initial linux support
Date: Sat, 24 Feb 2024 06:37:25 +0000
Message-ID: <290731.c1962275984@nixpkgs.nixlore.dev>
In-Reply-To: <290731@nixpkgs.nixlore.dev>
References: <290731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290731#issuecomment-1962275984
X-GitHub-Login: ninjarai4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping the appimage like this produces some undesirable behavior. A shell is usually expected to be able to access the whole system, but this package as it's written here runs in a FHS container. Try running `ls /etc/nixos` in warp, on my machine it produces `"/etc/nixos": No such file or directory (os error 2)` because it doesn't see the real root of the filesystem.
I think doing it the native way should be preferred.
