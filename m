From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Wed, 07 Aug 2024 08:23:22 +0000
Message-ID: <332917.c2272905045@nixpkgs.nixlore.dev>
In-Reply-To: <332917@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#issuecomment-2272905045
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i can't find reason why mindustry, i mean openjdk17, is missing zenity, bc nor in build and install phase zenity needed, but in https://github.com/NixOS/nixpkgs/issues/332831 opendjk17 is pointing at zenity

The reason is that zenity is a runtime executable (not library) dependency. Even if you put it in buildInputs nix won't use it because the zenity call is relative (just "zenity"), so there will be no reference to it in the output path.

To fix the issue you need to either patch the zenity call so that it uses an absolute path, or add zenity to $PATH in the makeWrapper call.

> rn i'm going to ask abut this on Mindustry socials

don't. this is a nixos-specific issue
