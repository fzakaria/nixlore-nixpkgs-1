From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: koodo-reader: Electron ozone flags are not populated on wayland
Date: Sat, 27 Apr 2024 18:35:48 +0000
Message-ID: <307245.c2081124384@nixpkgs.nixlore.dev>
In-Reply-To: <307245@nixpkgs.nixlore.dev>
References: <307245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307245#issuecomment-2081124384
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a wayland user, so I usually just copy this line from other electron apps' definitions and hope it works. I think the issue here is that when `wrapGAppsHook` is present `makeWrapper` will use the binary implementation, which doesn't expand shell variables, thus not making this work. It looks like I forgot about this behaviour when packaging this.
