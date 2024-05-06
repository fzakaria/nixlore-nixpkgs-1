From: "mailbun" <mailbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin (Plasma 6) cannot compress files using context menu
Date: Mon, 06 May 2024 12:18:22 +0000
Message-ID: <308540.c2095886155@nixpkgs.nixlore.dev>
In-Reply-To: <308540@nixpkgs.nixlore.dev>
References: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540#issuecomment-2095886155
X-GitHub-Login: mailbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ark was working fine by itself, but this seems to be an issue with manually added `ark` to `environment.systemPackages`, since just ark (same as `nix run nixpkgs#ark`, for example) defaults to qt5 version incompatible with QT6 version of Dolphin, and overrides `kdePackages.ark` that it actually needs. After changing it to `kdepackages.ark` (and presumably if you don't add it and use one bundled from plasma6 option), it now works fine. 

I guess I can close the issue?

P.S. Now I cannot add RAR support through overrides like I did before, which is why I added ark manually in the first place, but this seems to be not necessary anymore, it works if I just install `unrar` package and enable it in plugins.
