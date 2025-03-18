From: "Raagh" <Raagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.74.1 -> 0.74.2
Date: Tue, 18 Mar 2025 08:11:55 +0000
Message-ID: <388683.c2732046836@nixpkgs.nixlore.dev>
In-Reply-To: <388683@nixpkgs.nixlore.dev>
References: <388683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388683#issuecomment-2732046836
X-GitHub-Login: Raagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @kilianar sorry to bother you maybe you have an idea.

I am trying to run `portfolio` on wayland but I am encountering some extreme flickering in the UI. The fix mentioned [here](https://github.com/portfolio-performance/portfolio/issues/4504) does work.

I am trying to wrap the package with an environment variable so GDK_BACKEND always gets set when launching `portfolio` but failing to do so. Maybe you have an idea? 


```nix
  nixpkgs.overlays = [
    (final: prev: {
      portfolio = prev.portfolio.overrideAttrs (old: {
        postInstall =
          (old.postInstall or "")
          + ''
            wrapProgram $out/bin/portfolio --set GDK_BACKEND x11
          '';
      });
    })
  ];
```

when launching the app from rofi it still flickers, if I launch it from the terminal with the env variable manually set it does work.

[here](https://github.com/Raagh/dotfiles/blob/main/personal/home-manager/programs.nix) are my dotfiles in case you need them
