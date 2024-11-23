From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber extraConfig does not write a config
Date: Sat, 23 Nov 2024 05:19:15 +0000
Message-ID: <352440.c2495321195@nixpkgs.nixlore.dev>
In-Reply-To: <352440@nixpkgs.nixlore.dev>
References: <352440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352440#issuecomment-2495321195
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check `/etc/systemd/user/wireplumber.service.d/overrides.conf`, it should show that wireplumber configs are to a nix-store directory e.g.
```
Environment="XDG_DATA_DIRS=/nix/store/q45lchmbg047lip6cxnirqcx4cfbhf84-wireplumber-configs/share:/nix/store/61b60y38nk2zgzc3z151qqy86sdfha72-wireplumber-0.5.6/share"
```
follow that directory's `./wireplumber/wireplumber.conf.d/`, and you'll find your configs.
