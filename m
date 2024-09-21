From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Sat, 21 Sep 2024 22:59:04 +0000
Message-ID: <343606.rc1769669327@nixpkgs.nixlore.dev>
In-Reply-To: <343606.patch.0dcfe7e565e2@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev> <343606.patch.0dcfe7e565e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#discussion_r1769669327
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix

One other related thought that isn't blocking is I wonder if we can mark the config file as non-writable. Maybe that would catch issues like the config migration earlier as the bridge would refuse to start. It should also avoid problems with randomly generated keys getting written back to the config file then we don't preserve them.

The [release notes](https://github.com/mautrix/meta/releases/tag/v0.4.0) sort of suggest that this is a supported configuration:

> If you have prevented the bridge from writing to the config, you should update it manually.
