From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Sun, 02 Feb 2025 10:34:28 +0000
Message-ID: <376800.rc1938458098@nixpkgs.nixlore.dev>
In-Reply-To: <376800.rc1938363549@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev> <376800.rc1938363549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#discussion_r1938458098
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix

Checked all others, they are fine.

Back to this case: This was introduced in c13041c65cdf9c188aa3ef4ee9f0f7d5e7603dc4, where the source for this was still `grubCfg`, which in turn contains `@bootRoot@` references via `config.boot.loader.grub.extraEntries`. But in 8d092270d28d82aa5623bcde55a2ee85129ac1f1 this was changed to the now used syslinux bootloader, at which time the bootRoot variable became unused. Will remove it... and with it the whole substituteAll/replaceVars.
