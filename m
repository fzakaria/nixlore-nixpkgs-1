From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grocy: can't set all settings declaratively
Date: Mon, 20 Nov 2023 07:29:49 +0000
Message-ID: <266852.c1818374669@nixpkgs.nixlore.dev>
In-Reply-To: <266852@nixpkgs.nixlore.dev>
References: <266852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266852#issuecomment-1818374669
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would we just implement some special handling for the old attributes and map them to their new equivalents (and maybe also mark them as deprecated?).

`mkRenamedOptionModule`? https://github.com/NixOS/nixpkgs/blob/e6ad351c24c09af9b45b336be0331795193f136b/lib/modules.nix#L1118-L1123

Example: https://github.com/NixOS/nixpkgs/blob/e6ad351c24c09af9b45b336be0331795193f136b/nixos/modules/services/desktops/gnome/tracker-miners.nix#L13-L19

> Also, is there a preference between using environment variables and the `settingoverrides` method? It looks like the environment variables would have to be defined in PHP-FPM's configuration which doesn't seem ideal.

Personally, I'd prefer the `settingoverrides` method - it seems the easiest to implement.
