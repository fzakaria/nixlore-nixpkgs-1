From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 10:41:15 +0000
Message-ID: <355785.rc1841997371@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2435713058@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2435713058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1841997371
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)

I think the general approach when apps need such an intermingling of their static assets, config files, and state, is to put it somewhere under the service's `StateDirectory`. Home Assistant does something similar, see https://github.com/NixOS/nixpkgs/blob/689fed12a013f56d4c4d3f612489634267d86529/nixos/modules/services/home-automation/home-assistant.nix#L488

Peharps another alternative could be to use some temporary directory defined via `systemd.tmpfiles`.

Since `mktemp` things are not cleaned up automatically (AFAIK), this may cause disk space to balloon after a while for people who have a persistent `/tmp`.

In any case, it would be ideal to minimize these file operations as much as possible, but I'm not familiar with PV and so do not know how easy that would be.
