From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I cannot run auth.appimage in NixOS. error while loading shared libraries: libepoxy.so.0
Date: Thu, 24 Oct 2024 03:34:02 +0000
Message-ID: <350383.c2434176496@nixpkgs.nixlore.dev>
In-Reply-To: <350383@nixpkgs.nixlore.dev>
References: <350383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350383#issuecomment-2434176496
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      # Extra libraries and packages for Appimage run
      extraPkgs = pkgs:
        with pkgs; [
          ffmpeg # probably not needed
          imagemagick # probably not needed, leftover from my config
          libepoxy
          brotli
        ];
    };
  };
```

should work. In my case only launching the X11 backend works, by `export GDK_BACKEND=x11` beforehand.

But really you should be using the Nix packaged version, why are you fixated on using the appimage (which is not a native implementation)?
