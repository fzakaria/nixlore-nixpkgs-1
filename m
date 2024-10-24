From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transmission: improvements
Date: Thu, 24 Oct 2024 10:19:07 +0000
Message-ID: <350085.c2434877924@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085#issuecomment-2434877924
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I add a user to multiple groups declaratively though?

```nix
users.users."diniamo".extraGroups = [ config.transmission.group ];
```
Or:
```nix
users.groups.${config.transmission.group}.members = [ "diniamo" ];
```
