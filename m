From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aomenc buffer overflow
Date: Sat, 17 Aug 2024 10:55:56 +0000
Message-ID: <335229.c2294825580@nixpkgs.nixlore.dev>
In-Reply-To: <335229@nixpkgs.nixlore.dev>
References: <335229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335229#issuecomment-2294825580
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further testing and can reproduce the buffer overflow just with aomenc, by just inputting a webm file like so `aomenc test.webm -h 2160 -w 3840  -o test_out.webm`. This is especially strange as aomenc is not intended to be used that way. You are normally supposed to input y4m files. However, the aomenc inside this arch container will do it anyway, while the nix version crashes with the buffer overflow.
