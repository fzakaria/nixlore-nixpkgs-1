From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/zapret: improvements
Date: Wed, 16 Oct 2024 01:26:41 +0000
Message-ID: <348941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348941
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Improving NixOS Zapret module.

Now that https://github.com/NixOS/nixpkgs/pull/347805 got merged, which contained basic implementation, it's time to discuss possible QoL and functionality improvements. I'll draw some ideas bellow, yet I'm open to suggestions.

Again, those are just ideas to discuss. Or just leave the module as is to keep it simple?

## Better http processing.

Current implementation bypasses DPI that only tracks first packet within keep-alive session. It is fast, as it only requires processing of a single packet. But there are scenarios when DPI tracks all the packets. This needs a different approach of processing every packet. Should be slower in theory, tho I haven't tested it yet.

Straightforward solution is just to create an option for that. But I'm unsure as that'd either be dull "enable this if http doesn't work" or a description that is a bit too technical for the end user.

## UDP support.

Discord was blocked in Russia recently and it uses UDP for RTC. Zapret (nfqws) supports UDP even tho configuration is much more complicated. Only issue with that now is the fact that Discord works fine for me. Which means that I need to do a field operation of testing on a public WiFi or someone else testing that for me. I prepared a draft of possible configuration. I am also not aware of any other blocked services that use UDP.

## ~~Pre-configured targets.~~

Not a great idea. Not universal and requires too much maintenance. Result doesn't worth the effort.

This is purely QoL, but it might be nice to have options for specific services, like Youtube, which could be enabled like that:
```nix
services.zapret = {
  enable = true;
  target = {
    youtube.enable = true;
    discord.enable = true;
  };
};
```
It really should be called `whitelist.<target>` but I take the shame for missing that opportunity. Still it'd work as a whitelist by adding known domains to the `whitelist` - this does not include setting up `params` option (but might require enabling not yet available `udpSupport` option, which would likely append stuff to `params`). This solves the problem of finding all required domains for the service, i.e. Youtube requires 4 domains that are listed in `whitelist` example. But it introduces the problem of maintaining such lists.
The only issue I see is that it might not be universal for everyone, but still should cover most cases.

An alternative would be creating a Wiki page.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/348941
base-commit: 31eda4cd8e712caa8c0e0c49491f874288ce0af5
