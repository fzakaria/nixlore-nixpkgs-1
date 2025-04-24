From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Thu, 24 Apr 2025 22:24:11 +0000
Message-ID: <399356.c2828992525@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2828992525
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, `./beepertexts.desktop` should work (at least I would guess that, since `src` is set to the extracted contents)
> 
> Wow, that would make much more sense! Let me give it a try. @timon-schelling in that case I think we would still want the `postExtract` in `wrapType2` so we can collapse everything into `wrapType2` and make it much easier to follow.

No such luck:

```nix
       > install: cannot stat './beepertexts.png': No such file or directory
```

Looks like the directory doesn't have much:
```nix
ll -R /nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/
drwxr-xr-x - nixbld11 24 Apr 15:19 bin
drwxr-xr-x - nixbld11 24 Apr 15:19 share

/nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/bin:
lrwxrwxrwx - nixbld11 24 Apr 15:19 beeper -> /nix/store/3qqj1mi04siappq35j8gh3dvjngyd7yj-beeper-4.0.623-bwrap

/nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/share:
drwxr-xr-x - nixbld11 24 Apr 15:19 icons

/nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/share/icons:
drwxr-xr-x - nixbld11 24 Apr 15:19 hicolor

/nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/share/icons/hicolor:
drwxr-xr-x - nixbld11 24 Apr 15:19 512x512

/nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/share/icons/hicolor/512x512:
drwxr-xr-x - nixbld11 24 Apr 15:19 apps

/nix/store/hsfw7y0v04ss4xpv5jxxz45gly59q664-beeper-4.0.623/share/icons/hicolor/512x512/apps:
```
