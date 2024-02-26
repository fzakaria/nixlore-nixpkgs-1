From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal "No apps available" when opening links.
Date: Mon, 26 Feb 2024 21:55:13 +0000
Message-ID: <290370.c1965366756@nixpkgs.nixlore.dev>
In-Reply-To: <290370@nixpkgs.nixlore.dev>
References: <290370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290370#issuecomment-1965366756
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, this was an issue with `xdg-desktop-portal-gtk`
> 
> @jh-devv if you have a moment, mind summarizing what the fix was? might help the next person who encounters this, especially given how murky the situation still is over at 189851

@uninsane 
Oh, sorry! The issue was how the *xdg-deskpp-portal-gtk* uses its path variable, you have to add `exec-once = systemctl --user import-environment PATH` to your window manager e.g. Hyprland configuration!

I would say, somehow incorporate this to home manager as an default? https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238907955

Hope it works,
jh-devv
