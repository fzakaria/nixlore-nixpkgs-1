From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf-asahi: init at 8
Date: Sat, 26 Jul 2025 22:29:54 +0000
Message-ID: <420806.c3123458595@nixpkgs.nixlore.dev>
In-Reply-To: <420806@nixpkgs.nixlore.dev>
References: <420806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420806#issuecomment-3123458595
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't understand how general consumers like pipewire are supposed to pick up this attribute, without a global overlay.

I'm not sure I understand this question? 

This is where `alsa-ucm-conf-asahi` is being used in `apple-silicon-support/modules/sound/default.nix`

```nix
      # set up enivronment so that UCM configs are used as well
      environment.variables.ALSA_CONFIG_UCM2 = "${pkgs.alsa-ucm-conf-asahi}/share/alsa/ucm2";
      systemd.user.services.pipewire.environment.ALSA_CONFIG_UCM2 = config.environment.variables.ALSA_CONFIG_UCM2;
      systemd.user.services.wireplumber.environment.ALSA_CONFIG_UCM2 = config.environment.variables.ALSA_CONFIG_UCM2;
```

It's already being overridden to point to the `-asahi` package attribute. I do not understand how overriding the `alsa-ucm-conf` attribute would be a better approach than symlink joining the two attributes together? 

I've been using this derivation already in my personal branch of nixos-apple-silicon and I haven't reported any regressions.
