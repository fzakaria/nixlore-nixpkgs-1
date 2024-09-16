From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Mon, 16 Sep 2024 09:04:53 +0000
Message-ID: <318210.c2352368116@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2352368116
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused though - whether we use a wrapper or not shouldn't make a difference right?

You are right about the initial launch of MuseScore, but when you use File -> New, it launches another copy of MuseScore, and it does this (as is common on Linux) by executing the target of `/proc/self/exe`, which is `/nix/store/*-musescore-*/bin/.mscore-wrapped` and *this* becomes `argv0` of the new instance of MuseScore.
