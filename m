From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Sat, 08 Mar 2025 18:25:59 +0000
Message-ID: <381196.c2708431902@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#issuecomment-2708431902
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that my keyboard emits some keystrokes way too close to each other, which results in incorrect order inserted into the text field in Element. It actually doesn't happen in the latest Vekstop and I thought that it's probably due to the fact that they use different Electron versions. So I started searching for a new PR for Element and I found one.

I see that there are some issues with the final patch, so I tried just updating the Electron version and hope that it won't break something:

```nix
  package =
    (pkgs.element-desktop.override {electron_33 = pkgs.electron;})
    .overrideAttrs (_: finalAttrs: {
      installPhase =
        finalAttrs.installPhase
        + ''wrapProgram $out/bin/element-desktop --set GTK_THEME Adwaita:dark'';
    });
```

And indeed this fixed my issue. So for this PR I can only leave a question of why is the latest `pkgs.electron` isn't used by default? Will it actually break something? I would've liked it if I can update nixpkgs and with it all electron apps are updated too, not just Vekstop, but Element as well. For example `pkgs.youtube-music` also uses the latest version.


## Update

I rebooted the system and when Element and Vekstop were automatically opened, I noticed that this timinig issue still persisted, at least in Element. After restarting the app it disappeared again. So I'm not sure if this is due to some "first boot" problem or something else completely undebuggable.
