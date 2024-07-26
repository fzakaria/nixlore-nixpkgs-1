From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg` -> `frei0r` -> `opencv` -> `ffmpeg` circular dependency
Date: Fri, 26 Jul 2024 16:23:00 +0000
Message-ID: <330181.c2253091526@nixpkgs.nixlore.dev>
In-Reply-To: <330181@nixpkgs.nixlore.dev>
References: <330181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330181#issuecomment-2253091526
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  this is just one of a few dependencie circles ffmpeg is involved in another one would be chromaprint.

Are you sure? I was able to fix the `frei0r` circular dependency by doing
```nix
final: prev: {
  ffmpeg = final.ffmpeg-full.override {
    frei0r = final.frei0r.override {
      opencv = final.opencv.override {
        ffmpeg = prev.ffmpeg;
      };
    };
  };
  # instead of
  # ffmpeg = final.ffmpeg-full;
}
```

It seems that `chromaprint` actually explicitly depends on `ffmpeg_6` instead of `ffmpeg`, so there is no infinite recursion in that case (although it still ends up including two instances of `ffmpeg` in its closure).

Of course, this isn't a very nice fix, because the resulting packages end up building and using multiple instances of `ffmpeg`/`opencv`. I wonder what is the idiomatic way to fix such issues in nix/nixpkgs?
