From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Fri, 27 Dec 2024 01:40:14 +0000
Message-ID: <368440.c2563223039@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2563223039
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that avx instructions are required in the library ( https://github.com/v-novaltd/LCEVCdec ) constructor, so just linking with it makes ffmpeg fail even if he's not using that library.

It doesn't seem related to Vmaf ?

That also matches that this is a recent regression, because lcevcdec was added to nixpkgs only recently.


I think requiring avx for some ffmpeg modules makes sense, but these libraries really shouldn't be using a constructor function at link time and rely on explicit init by ffmpeg only if they are used...
