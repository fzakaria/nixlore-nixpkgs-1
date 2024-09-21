From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Sat, 21 Sep 2024 22:52:57 +0000
Message-ID: <343606.rc1769668600@nixpkgs.nixlore.dev>
In-Reply-To: <343606.patch.0dcfe7e565e2@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev> <343606.patch.0dcfe7e565e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#discussion_r1769668600
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix

I don't know how to best alert users for this. This can be a breaking change if they are setting old values which will no longer get auto-migrated.

Unfortunately no required options have changed path, so there is no obvious setting to check.

Option 1: Add a `migratedTo04Config = true` flag which which fails until you set it. This would let people know that they need to update by failing their config eval.

Option 2: Support both versions and have a flag to switch to the newer one.

Option 3: Add checks for many (all?) known properties have have been moved.

I don't really like any of these options. But we probably need to do 1 or 3.
