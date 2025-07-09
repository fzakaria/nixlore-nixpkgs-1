From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nagstamon: add missing dependency and add myself as maintainer
Date: Wed, 09 Jul 2025 18:04:30 +0000
Message-ID: <423811.c3053549045@nixpkgs.nixlore.dev>
In-Reply-To: <423811@nixpkgs.nixlore.dev>
References: <423811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423811#issuecomment-3053549045
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, just built from your commit, and it also couldn't find `pipewire`, but it dumped a core instead of a traceback:
```console
~/s/nixpkgs on  HEAD (395ff47)
$ result/bin/nagstamon.py
[Errno 2] No such file or directory: '/home/acid/.nagstamon/nagstamon.pid'
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols

(python3.13:230319): GLib-GIO-ERROR **: 21:02:34.426: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  result/bin/nagstamon.py
```
I'm assuming two things: either
1. qt-multimedia is the problem, cuz it can't find Pipewire libs (judging by `nix-tree`, it's not linked directly, only via one of GStreamer plugins), or
2. `pipewire-jack` reroute (`services.pipewire.jack.enable`) might be the problem
