From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sat, 08 Jun 2024 05:02:32 +0000
Message-ID: <304349.c2155810548@nixpkgs.nixlore.dev>
In-Reply-To: <304349@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#issuecomment-2155810548
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the small investigation I did, I will rule Sublime as broken.

Starting at

https://github.com/sublime-music/sublime-music/blob/0b4ba69a7ff7ad2dfcb0a264587921f323030766/tests/player_tests/mpv_tests.py#L28

It directs to

https://github.com/sublime-music/sublime-music/blob/0b4ba69a7ff7ad2dfcb0a264587921f323030766/sublime_music/players/mpv.py#L137

that goes to pythonPackages.mpv:

https://github.com/jaseg/python-mpv/blob/5bb298ad11b7ad7dbeeddfd87546c0d34b28397c/mpv.py#L1229

that throws the exception at

https://github.com/jaseg/python-mpv/blob/5bb298ad11b7ad7dbeeddfd87546c0d34b28397c/mpv.py#L142

In MPV code:

https://github.com/mpv-player/mpv/blob/fe709c986b5fcf9a87f58fa0de956d67aaadaa29/libmpv/client.h#L308

https://github.com/mpv-player/mpv/blob/fe709c986b5fcf9a87f58fa0de956d67aaadaa29/libmpv/client.h#L944

P.S.: a bug report?

https://github.com/sublime-music/sublime-music/pull/461
