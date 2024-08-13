From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Tue, 13 Aug 2024 10:04:28 +0000
Message-ID: <277531.rc1715029906@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1715029906
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

What about an assertion? Could we require the user to provide its wm, and check 
```
config.xdg.portal.config.${wm}."org.freedesktop.impl.portal.FileChooser" == ["termfilechooser"];
```
Or even a boolean `acceptAdditionalConfigurationRequired`, akin to acme `acceptTerms`

Maybe this is going too far though
