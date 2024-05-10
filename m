From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Fri, 10 May 2024 16:44:47 +0000
Message-ID: <310227.c2104919121@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2104919121
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > yeah this seems to be a case of [Vencord/Vesktop#516](https://github.com/Vencord/Vesktop/issues/516). could those affected try disabling the system version of vencord by overriding the package? this can be done with `vesktop.override { withSystemVencord = false; }`
>
>
>
> I'm trying my best, but I can't seem to figure out how to override a package :/ maybe I'm dumb but I just cannot figure out how to do it in my configuration.nix, sorry

So in your `environment.systemPackages` or `users.users.<your name>.packages`, replace `vesktop` with `(vesktop.override { withSystemVencord = false; })`. The parens are necessary since otherwise Nix would parse that as two separate list items, `vesktop.override` and `{ withSystemVencord = false; }`, neither of which are valid packages.
