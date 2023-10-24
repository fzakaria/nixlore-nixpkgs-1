From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos
Date: Tue, 24 Oct 2023 16:44:20 +0000
Message-ID: <263157.c1777627598@nixpkgs.nixlore.dev>
In-Reply-To: <263157@nixpkgs.nixlore.dev>
References: <263157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263157#issuecomment-1777627598
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed, `convert` bails instantly with the new patch in https://github.com/NixOS/nixpkgs/commit/5655c7f0be9e63d2511345c74452c099f86eddb6

```
$ time ~/nixpkgs/result/bin/convert -background none -resize 16x16 bar.png foo.png                              imagemagick 
convert: time limit exceeded `bar.png' @ fatal/cache.c/GetImagePixelCache/1707.

________________________________________________________
Executed in   13.75 millis    fish           external
   usr time    8.42 millis  277.00 micros    8.15 millis
   sys time    5.14 millis   52.00 micros    5.09 millis

```
