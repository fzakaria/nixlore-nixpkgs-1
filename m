From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-daemon doesn't pick up resolvconf
Date: Wed, 25 Oct 2023 23:02:36 +0000
Message-ID: <262681.c1780173755@nixpkgs.nixlore.dev>
In-Reply-To: <262681@nixpkgs.nixlore.dev>
References: <262681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262681#issuecomment-1780173755
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense to me. Were you planning to open a PR?

One change I would request is to only include `config.networking.resolvconf.package` if resolvconf is enabled, since this reference would force the package to be installed. Something like

``` nix
systemd.services.mullvad-daemon.path = lib.mkIf config.networking.resolvconf.enable [
  config.networking.resolvconf.package
];
```

(Also yes, I renamed my GH account from patricksjackon -> arcuru. I missed updating my handle here and will do that shortly).
