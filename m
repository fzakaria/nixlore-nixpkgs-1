From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio fails to use lossless audio
Date: Fri, 29 Nov 2024 18:38:58 +0000
Message-ID: <356683.c2508307902@nixpkgs.nixlore.dev>
In-Reply-To: <356683@nixpkgs.nixlore.dev>
References: <356683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356683#issuecomment-2508307902
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following module in my home-manager config:

```
{pkgs}: let
  obs-studio = pkgs.obs-studio.override {ffmpeg = pkgs.ffmpeg_6;};
in {
  enable = true;
  package = obs-studio;

  plugins = builtins.map (pkg: pkg.override {inherit obs-studio;}) (with pkgs.obs-studio-plugins; [
    input-overlay
    obs-pipewire-audio-capture
    wlrobs
  ]);
}
```

The relevant line is line 2, where I'm overriding the `ffmpeg` input to the `obs-studio` package use `ffmpeg_6`.

I also override `obs-studio` for each plugin, just to be sure. I'm not certain that is required, but it makes things easier.
