From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: fix with nix-upgrade
Date: Mon, 23 Sep 2024 10:30:35 +0000
Message-ID: <343709.c2367817386@nixpkgs.nixlore.dev>
In-Reply-To: <343709@nixpkgs.nixlore.dev>
References: <343709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343709#issuecomment-2367817386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a NixOS / systemd thing that doesn't require review from the Nix team.

It seems pretty harmless. I suppose the kernel is clever enough to "close" the file system when the only mount is read-only or something? Or maybe we're just relying on the kernel to finish up nicely during its final procedure before shutting down the all the remaining hardware. I'm not an expert on this, but as far as Nix is concerned, sounds good to me.
EDIT: not sure why I'm talking about shutdown, which is largely irrelevant. Leaving `/nix/store` untouched during switching sounds ok.
