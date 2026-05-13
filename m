From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: Fix systemd-vconsole-setup
Date: Wed, 13 May 2026 21:06:41 +0000
Message-ID: <299456.c4445211889@nixpkgs.nixlore.dev>
In-Reply-To: <299456@nixpkgs.nixlore.dev>
References: <299456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299456#issuecomment-4445211889
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We only add the fonts if cfg.font != null, if I understand this module correctly, this does not undo https://github.com/NixOS/nixpkgs/commit/18363cad97e994b5c30c8271e7cffef0fe1c82a1.

You did not understand correctly and it does effectively undo that. The whole point of `earlySetup` is to not set fonts in stage 1 or add the font files to initrd when `earlySetup` is false. I had an actual fix for this issue a couple weeks ago but no one reviewed it and I didn't know this PR existed https://github.com/NixOS/nixpkgs/pull/513860
