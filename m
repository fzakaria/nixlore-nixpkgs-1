From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-bandcamp / python3-urllib3: connect to bandcamp.com gets error 403
Date: Mon, 09 Sep 2024 05:35:54 +0000
Message-ID: <332223.c2337165817@nixpkgs.nixlore.dev>
In-Reply-To: <332223@nixpkgs.nixlore.dev>
References: <332223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332223#issuecomment-2337165817
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks @woffs I can finally listen to bandcamp again :heart: 

I went with the overlay route, which works closely enough the same (I'm just used to it):
```
{...}:
{
  nixpkgs.overlays = [
    # 2024-09-08
    # https://github.com/NixOS/nixpkgs/issues/332223
    (_: prev: {
      mopidy-bandcamp = prev.mopidy-bandcamp.overrideAttrs (
        _: {patches = ../../data/bandcamp.patch;}
      );
    })
  ];
```
