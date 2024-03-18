From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt6 syncthingtray on GNOME is broken
Date: Mon, 18 Mar 2024 13:30:21 +0000
Message-ID: <295345.c2003910840@nixpkgs.nixlore.dev>
In-Reply-To: <295345@nixpkgs.nixlore.dev>
References: <295345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295345#issuecomment-2003910840
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I narrowed it down to this home manager config:
```
qt.platformTheme.name = "gnome";
```
which then used an unmaintained [platform theme plugin](https://github.com/FedoraQt/QGnomePlatform). So excuse the caused commotion, I'll fix the issue in [home manager](https://github.com/nix-community/home-manager/pull/5156) and update this issue's description in case someone stumbles onto the same problem.
