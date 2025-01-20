From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs-flake: enable flakes in systems built from flakes, make ISO behave well
Date: Mon, 20 Jan 2025 00:18:30 +0000
Message-ID: <374460.rc1921668475@nixpkgs.nixlore.dev>
In-Reply-To: <374460.rc1921415653@nixpkgs.nixlore.dev>
References: <374460@nixpkgs.nixlore.dev> <374460.rc1921415653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374460#discussion_r1921668475
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix

> yes, there could be a symlink somewhere including in the top level system derivation and then go through /run/current-system. but also flakes can't be pointed at a channel, e.g., because their name is wrong which would trigger https://github.com/NixOS/nix/issues/7075

Why would we point the Flake registry entry to that channel? Unless I'm completely missing something here, couldn't we keep the current behavior of `nix.registry` pointing to `cfg.source` while using the top-level symlink exclusively for the `nixPath` entry?

> i hope it's reported and fixed soon.

The issue I described is actually the one you linked before, so thanks for finally pointing it out to me. I had been putting off reporting it for a while lol

But yeah, we are definitely hitting that bug with the current `flake:nixpkgs` implementation. It'd be great to get around it

Edit: I guess this is already being hit with the current registry implementation as well 🫠 
![image](https://github.com/user-attachments/assets/138aecce-ea9a-4ae6-8e38-5aaf07af456c)
