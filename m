From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Wed, 24 Sep 2025 14:21:22 +0000
Message-ID: <375352.c3328794229@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-3328794229
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin @MOIS3Y @SudoNova If any of you has a working L2TP-over-IPsec setup, could you please check if the following overlay (which effectively reverts https://github.com/NixOS/nixpkgs/pull/372967) fixes the issue for you?
```nix
final: prev:

let
  inherit (final.lib) filter hasPrefix;

in {
  strongswan = prev.strongswan.overrideAttrs (old: {
    configureFlags = filter (flag: ! hasPrefix "--sysconfdir=" flag) old.configureFlags;
    installFlags = filter (flag: ! hasPrefix "sysconfdir=" flag) old.installFlags;
  });
}
```
It did make things work on my IKEv2-only setup.
