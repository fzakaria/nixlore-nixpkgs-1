From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixpkgs-flake: enable flakes in systems built from flakes, make ISO behave well
Date: Sun, 19 Jan 2025 04:35:41 +0000
Message-ID: <374460.rc1921415653@nixpkgs.nixlore.dev>
In-Reply-To: <374460.patch.cee59bf4e3ff@nixpkgs.nixlore.dev>
References: <374460@nixpkgs.nixlore.dev> <374460.patch.cee59bf4e3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374460#discussion_r1921415653
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix

Couldn't we make the nixpkgs channel point to `config.nixpkgs.flake.source` directly instead of going through the registry?

I've been using this in my [own configuration](https://github.com/getchoo/flake/commit/cd83178489bdc1990d071b1f9b1a9e35c1a2faac) for a bit, since it seems to also avoid some weird copying behavior in Nix 2.24 (though it could totally still be happening and it's not being logged in the same way, I've just never noticed a similar pause in use)
