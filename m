From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_DeaDBeeF_1.9.6_=E2=86=92_1.9.6_with_Mediali?= =?utf-8?q?b?=
Date: Tue, 04 Mar 2025 23:59:09 +0000
Message-ID: <387130.c2699301048@nixpkgs.nixlore.dev>
In-Reply-To: <387130@nixpkgs.nixlore.dev>
References: <387130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387130#issuecomment-2699301048
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been trying to get it to enable the media lib plugin, but wasn't successful. I have this is in systemPackages:

```nix
    (pkgs.deadbeef-with-plugins.override {
      plugins = [
        pkgs.deadbeefPlugins.headerbar-gtk3
        pkgs.deadbeefPlugins.mpris2
        pkgs.deadbeefPlugins.musical-spectrum
      ];

      deadbeef = pkgs.deadbeef.overrideAttrs (oldAttrs: {
        configureFlags = (oldAttrs.configureFlags or [ ]) ++ [ "--enable-medialib" ];
      });
    })
```

Though I'm very unfamiliar with these things, so I'm just trying stuff out without really knowing what should/could work.
