From: "carsonhenrich" <carsonhenrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on darwin pulls in pipewire, causes eval error
Date: Fri, 24 Jan 2025 01:43:09 +0000
Message-ID: <366581.c2611367059@nixpkgs.nixlore.dev>
In-Reply-To: <366581@nixpkgs.nixlore.dev>
References: <366581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366581#issuecomment-2611367059
X-GitHub-Login: carsonhenrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling in `pipewire` can be avoided by simply wrapping `firefox-unwrapped` yourself, ie. 

```nix
{ pkgs ? import ./. {} }: with pkgs; (wrapFirefox.override {pipewire = null;}) firefox-unwrapped {}
```

However, `wrapFirefox` makes additional assumptions, ie. the location of the binary and other files, that do not hold up when considering Darwin devices. 

Although I don't expect a fix to this would be too difficult or take long enough to require it, should `firefox` be marked as broken on `x86_64-darwin` and `aarch_64-darwin` to help direct users the right direction?
