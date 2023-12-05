From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: disable DynamicUser
Date: Tue, 05 Dec 2023 01:05:24 +0000
Message-ID: <271751.c1839824488@nixpkgs.nixlore.dev>
In-Reply-To: <271751@nixpkgs.nixlore.dev>
References: <271751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271751#issuecomment-1839824488
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know this instance, but I thought the way to handle this (generally) was to create a group that has read access to the secret, and add that group to the service SupplementaryGroups list. Have you tried it?

Good point, that works too. My usual way to handle this (using [sops-nix](https://github.com/Mic92/sops-nix)) is to set the owner of the secret to the service user. This feels more convenient to me, compared to creating a group, setting SupplementaryGroups and specifying the secret's mode (at least for sops-nix, it's 0400 by default).
