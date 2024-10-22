From: "HippieMitch" <HippieMitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: remove all `/usr/` prefixes to fix install dirs
Date: Tue, 22 Oct 2024 16:34:09 +0000
Message-ID: <350268.c2429749917@nixpkgs.nixlore.dev>
In-Reply-To: <350268@nixpkgs.nixlore.dev>
References: <350268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350268#issuecomment-2429749917
X-GitHub-Login: HippieMitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works on my system. Tested with this overlay
> 
> ```nix
> tlp = prev.tlp.overrideAttrs (old: {
>   postPatch = ''
>     substituteInPlace Makefile --replace-fail ' ?= /usr/' ' ?= /'
>   '';
>   makeFlags = [
>     "TLP_NO_INIT=1"
>     "TLP_WITH_ELOGIND=0"
>     "TLP_WITH_SYSTEMD=1"
> 
>     "DESTDIR=${placeholder "out"}"
>   ];
> });
> ```

I can confirm that this works on my machine as well.
