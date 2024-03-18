From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5.settings.InputMethod Declarative Configuration not working
Date: Mon, 18 Mar 2024 01:14:13 +0000
Message-ID: <296703.c2002707783@nixpkgs.nixlore.dev>
In-Reply-To: <296703@nixpkgs.nixlore.dev>
References: <296703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296703#issuecomment-2002707783
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos fcitx5 setting module only creates an ini file from nix attrset simply. If your configuration doesn't take effect, the only reason is that some are wrong to read by fcitx5.

I have a glance of the threads. And I suggest you to show `/run/current-system/sw/etc/xdg/fcitx5/{config,profile}` as well. You should also check the kde environment (not your terminal) variable `XDG_CONFIG_DIRS` whether contains that path.

By the way, there is no documentation about that configuration file in fcitx5. It is suggested to generate that file by `fcitx5-configtool`. You can compare the one nix generated and the one fcitx5 generated.
