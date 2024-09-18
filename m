From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng fails to parse escaped newlines
Date: Wed, 18 Sep 2024 16:31:29 +0000
Message-ID: <342642.c2358925360@nixpkgs.nixlore.dev>
In-Reply-To: <342642@nixpkgs.nixlore.dev>
References: <342642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342642#issuecomment-2358925360
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall thanks for the report! I've looked a little into this so far and switch-to-configuration doesn't actually use _that_ much of the unit file contents, which could be fine considering that systemd's DBus interface exposes almost all of their unit properties as DBus properties. However, since NixOS uses some custom unit properties (think `X-StopIfChanged`), these aren't exposed as DBus properties. So instead I've gone the route of adding support for multi-line values in the INI parser used for switch-to-configuration-ng, with the eventual goal of upstreaming this support to that crate. This isn't going to be something that's immediately ready though, I should have a PR for review within the coming days. For now, I would recommend opting out of the switch-to-configuration-ng implementation with the following config until it's fixed:

```nix
{
  system.switch.enableNg = false;
}
```
