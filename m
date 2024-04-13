From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh no longer start
Date: Sat, 13 Apr 2024 00:56:33 +0000
Message-ID: <301444.c2052772354@nixpkgs.nixlore.dev>
In-Reply-To: <301444@nixpkgs.nixlore.dev>
References: <301444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301444#issuecomment-2052772354
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```shell
> > python3.withPackages (p: with p; [ xonsh ])'
> > ```
> 
> Not sure this ever worked—`xonsh` in this expression is coming from Nixpkgs directly, not `p`. It still does not work after #302385.

That's a different issue. You should probably use `xonsh.override { extraPackages = ps: with p; [ ... ]; }` instead. However, if you really need the full python env, unfortunately there's no way to use it outside the xonsh derivation for now. Maybe we should add it to `passthru`.
