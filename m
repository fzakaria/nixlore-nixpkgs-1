From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Mon, 06 Jan 2025 21:15:29 +0000
Message-ID: <370704.c2573940052@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2573940052
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yep, you should still be able to do that. If you want to quickly test a change without committing to it in your NixOS config, you can just add something to the `SAVE_CONFIG` section (although the comment there does point out you probably shouldn't modify that section, because klipper could stamp over anything you change there).

Also, if you wanted to permanently persist something outside of your Nix config, you can add an include section in `settings` that points to a path that isn't manged by NixOS.
