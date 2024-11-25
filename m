From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `heroic`: `gamescope` does not work
Date: Mon, 25 Nov 2024 04:30:23 +0000
Message-ID: <358847.c2496757382@nixpkgs.nixlore.dev>
In-Reply-To: <358847@nixpkgs.nixlore.dev>
References: <358847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358847#issuecomment-2496757382
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why disabling `renice` is having an effect, but you need to add `gamescope` to the `heroic` FHS env.
```nix
    (heroic.override {
      extraPkgs = pkgs: [
        pkgs.gamescope
      ];
    })
```
(In addition to enabling it via the NixOS module, which you have already done.)  Could you please try this?

I know this needs to be documented somewhere; I'm just not sure where.  Perhaps just a page on the NixOS wiki.
