From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.26.15 -> 1.26.18
Date: Sun, 26 Jan 2025 00:43:39 +0000
Message-ID: <375821.c2614153907@nixpkgs.nixlore.dev>
In-Reply-To: <375821@nixpkgs.nixlore.dev>
References: <375821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375821#issuecomment-2614153907
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, this update broke volume mounting for me. I suspect this line of [the changelog](https://launchpadlibrarian.net/771911330/README.TXT) to be part of the issue :
> 
> > * Simplify sudo session detection logic.
> 
> Maybe it's just the way my system is set up but I don't think I have a special sudo setup 🤔
> 
> The error it gives when mounting a volume, after entering the password :
> 
> > No such file or directory:
> > sudo not found in system directories
> > VeraCrypt::CoreService::SendRequest:317
> 
> Running Veracrypt in verbose mode (`--verbose`) doesn't give more info, unfortunately.
> 
> Going back to 1.26.15 through an overlay fixes the issue so it doesn't seem related to other nixpkgs updates.

Looks like it stems from this commit here: https://github.com/veracrypt/VeraCrypt/commit/2cca2e1dafa405addc3af8724baf8563f352ac1c
