From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Dev Edition: Fails to set WM_CLASS correctly
Date: Sat, 03 May 2025 23:07:23 +0000
Message-ID: <404018.c2848849483@nixpkgs.nixlore.dev>
In-Reply-To: <404018@nixpkgs.nixlore.dev>
References: <404018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404018#issuecomment-2848849483
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am cursed to be forever stomping on this bug.

> I think the solution for this bug is to just add `--class ${wmClass}` to the `makeDesktopItem` `exec` field on line 210.

I hope it doesn't come to this. The correct fix for our build should be to set `MOZ_APP_REMOTINGNAME`, which is what we're doing [here](https://github.com/NixOS/nixpkgs/blob/b440606b4212f01eac9d24e5fbb9ab0b281b5548/pkgs/applications/networking/browsers/firefox/common.nix#L442), and for the bin build to keep our `wmClass` in all-packages.nix in sync with whatever Firefox uses (which I guess is `firefox-dev` now?). The latter seems like an easy fix, but if the former isn't working we should figure out why and change our configure script accordingly.
