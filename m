From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: warn about `services.xserver.autorun` needing multiple steps to take effect
Date: Thu, 12 Dec 2024 17:42:36 +0000
Message-ID: <362902.r2500377620@nixpkgs.nixlore.dev>
In-Reply-To: <362902@nixpkgs.nixlore.dev>
References: <362902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362902#pullrequestreview-2500377620
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's change this instead:

https://github.com/NixOS/nixpkgs/blob/bc4d5823e485c6ab32830cf89fceacd5afb1c5d3/nixos/modules/services/misc/graphical-desktop.nix#L64

```
systemd.defaultUnit = lib.mkIf (!xcfg.autorun && (xcfg.autorun || dmcfg.enable)) "graphical.target";
```
