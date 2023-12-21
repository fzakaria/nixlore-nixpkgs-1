From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makemkv broken after upgrade to 23.11 - "Failed to execute external program 'ccextractor' from location '/usr/local/bin/ccextractor'"
Date: Thu, 21 Dec 2023 01:01:53 +0000
Message-ID: <273687.c1865333637@nixpkgs.nixlore.dev>
In-Reply-To: <273687@nixpkgs.nixlore.dev>
References: <273687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273687#issuecomment-1865333637
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I'm trying to reproduce this but can't so far.

ccextractor seems vendored with makemkv and is compiled as ``mmccextr``.

I tested running on your nixos-version commit b4372c4924d9 with makemkv debug mode enabled with a random dvd with an empty `~/.MakeMKV`

subtitle info before clicking write
```
Track information
Type: Subtitles
Language: English
Codec: Closed Captions → Text
Output format: Text subtitles ( Lossy conversion )
MKV Flags: Default
```
Debug log with successful save:
```
CCX001: Launching /nix/store/plfmh0c191zsv7sj2pwhmgy9pmyc2xxi-makemkv-1.17.5/bin/mmccextr
001003:0020 DEBUG: Code 0 at z6jq?_t<B1y?.8j.EyG^=::29393631
001003:0020 DEBUG: Code 0 at z6jq?_t<B1y?.8j.EyG^=::29393631
CCX001: CCExtractor 0.88, Carlos Fernandez Sanz, Volker Quetschke.
CCX001: Teletext portions taken from Petr Kutalek's telxcc
CCX001: This is a reduced-functionality version optimised for DVD closed captions transcoding.
CCX001: --------------------------------------------------------------------------
CCX001: -----------------------------------------------------------------
CCX001: Reading from standard input
CCX001: Analyzing data in CCExtractor's binary format
CCX001: Sending captions to stdout.
```
Is `app_ccextractor` set in ``~/.MakeMKV/settings.conf``?

Was this working for you in 23.05? Is this the only disc that won't work?
