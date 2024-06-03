From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Mon, 03 Jun 2024 12:25:21 +0000
Message-ID: <316239.c2145071680@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#issuecomment-2145071680
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it look after into the `.desktop` pr, indead would break the `configFile` option.

Setting to `/etc/xdg` would work, but for users that used previous `configFile` options, it may not be the cleanest especially one multiple users system.

I'm a bit new to options, could the desktop file be wrapped in it's own derivation, with something like this?
```nix
postPatch = ''
  substituteInPlace resources/qtile.desktop \
    --replace-fail "qtile start" "qtile start --config ${cfg.configFile}"
'';
```
