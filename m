From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd_fonts.symbols_only: Font is not installed
Date: Fri, 09 May 2025 08:08:13 +0000
Message-ID: <405476.c2865577516@nixpkgs.nixlore.dev>
In-Reply-To: <405476@nixpkgs.nixlore.dev>
References: <405476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405476#issuecomment-2865577516
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, though not related to this issue, if you're using OBS, I recommend using WrapOBS as this allows plugins (I don't like how it's currently done, but this is how it is). My config for example is:

```nix
environment.systemPackages = with pkgs; [
  (wrapOBS {
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-vkcapture
      obs-gstreamer
      obs-pipewire-audio-capture
      obs-vaapi
      obs-source-record
      input-overlay
      obs-text-pthread
    ];
  })
];
