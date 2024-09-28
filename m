From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Sat, 28 Sep 2024 16:16:13 +0000
Message-ID: <345121.c2380723891@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2380723891
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that's what I tried doing as a local stopgap [here](https://github.com/MithicSpirit/nixos/blob/8c59411a63d198040690d8d8331bbe8b617f8954/host/gaming/default.nix)

That LGTM but please use `writeShellScript` as it's more idiomatic.

Perhaps we'd instead want a `listOf str` as an interface where each `str` is a shell script. `lines` would merge multiple different scripts set in multiple places which could share bash variable state in an undesired manner or abort early due to `exec`.

> I think joining the strings with `\n ` would be better.

The problem I have with that it's kinda hacky and messes with the auto-generated format.
