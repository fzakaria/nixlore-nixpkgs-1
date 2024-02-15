From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 15 Feb 2024 11:05:30 +0000
Message-ID: <288992.c1945863968@nixpkgs.nixlore.dev>
In-Reply-To: <288992@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#issuecomment-1945863968
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much better yeah. Just, I just realized, can you remove the space as I mentioned in the thread, like change:
```
{ lib
  , stdenv
  , fetchurl
  , autoPatchelfHook
  , libX11
  , libXpm
  , alsa-lib
  , bzip2
  , zlib
  , kdialog
  , libgcc
  , makeWrapper
  , copyDesktopItems
  , makeDesktopItem
}:
```
into
```
{ lib
, stdenv
, fetchurl
, autoPatchelfHook
, libX11
, libXpm
, alsa-lib
, bzip2
, zlib
, kdialog
, libgcc
, makeWrapper
, copyDesktopItems
, makeDesktopItem
}:
```
This formatting is quite important to maintain a uniform style across packages (and so far it worked fairly well, only 2 packages in the whole nixpkgs use this bad style). Soonish, I think a new formatting standard will be applied (maybe even automatically) following a new RFC, but so far we need to do it manually and use this style (make sure to do your commit with `git commit -a --amend --no-edit`)

But I'm not sure to understand why fborg complains… https://gist.github.com/GrahamcOfBorg/9c87792a8a3d2c91903c317e717d6cc3, might be related? https://github.com/NixOS/ofborg/issues/518
