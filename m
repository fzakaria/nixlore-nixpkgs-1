From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Thu, 28 Nov 2024 15:55:25 +0000
Message-ID: <341598.c2506417896@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2506417896
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is the best approach, but I think deployment is faster, if the nix evaluations fails first. Otherwise you have to check the service, which at some point probably has to be done anyway.

It's possible to check config at a build-time, like this:
https://github.com/NixOS/nixpkgs/blob/a04f8743c79181522067bac025431890923b3da1/nixos/modules/services/databases/victoriametrics.nix#L25
But crab-hole needs to be able to validate the config and exit with code 0 if config is valid.
