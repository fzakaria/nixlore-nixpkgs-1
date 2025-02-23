From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after 19a4941 ("nixos/resolvconf: add a resolvconf group")
Date: Sun, 23 Feb 2025 01:02:49 +0000
Message-ID: <353225.c2676481828@nixpkgs.nixlore.dev>
In-Reply-To: <353225@nixpkgs.nixlore.dev>
References: <353225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353225#issuecomment-2676481828
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple fix for this you can use today. You could set the value to an explicit true/false but this will gracefully handle a networkd-based/resolved-based system:
```nix
{ config, ... }: {
  networking.resolvconf.enable = !config.services.resolved.enable;
}
```
