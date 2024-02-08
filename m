From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Thu, 08 Feb 2024 09:55:08 +0000
Message-ID: <277531.rc1482701159@nixpkgs.nixlore.dev>
In-Reply-To: <277531.rc1477351615@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.rc1477351615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1482701159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

I do not think the purpose of options is to be advertising space :stuck_out_tongue_winking_eye:

More seriously, the issue is that you will always need to configure at least `xdg.portal.config`, as the module system has no way of knowing what DE you use.

Unless we do something like `pam.nix` and have `xdg.portal.config.<my-random-wm>.enableTermFileChooser = true`. But that would be a lot of code (detecting what portals are supported, and then merging it with existing DE settings) and would not work for portal implementation that expose more that one portals (having boolean option would need to be all or nothing. And having it granular does add little value compared to just setting it up directly in config.)
