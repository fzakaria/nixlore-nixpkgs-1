From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix_workspace
Date: Mon, 21 Oct 2024 00:15:23 +0000
Message-ID: <348868.c2425313504@nixpkgs.nixlore.dev>
In-Reply-To: <348868@nixpkgs.nixlore.dev>
References: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2425313504
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** Bad & wrong, see [next comment for good code](https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2429273888).

> Here is an overlay that makes things compile again:
> 
> ```
> final: prev: {
>   […]
> }
> ```

I got an infinite recursion error when using that (`libvorbis = final.libvorbis` seems to be the issue), but [this](https://gitlab.com/engmark/root/-/merge_requests/672/diffs) worked:

```
{
  nixpkgs.overlays = [
    (final: prev: {
      libvorbis = prev.libvorbis.override {
        libogg = final.libogg.overrideAttrs (prevAttrs: {
          cmakeFlags = (prevAttrs.cmakeFlags or [ ]) ++ [ (final.lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
        });
      };
    })
  ];
}
```

(Well, it's still building, but it hasn't failed yet :grin:.)

OK, that built for a few hours and then failed.
