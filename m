From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 08:59:43 +0000
Message-ID: <404045.rc2105764335@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105764335
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix

I can see this file becoming harder to read as more addons are added. I suggest splitting each addon to a separate directory and making a scope out of that (see [here](https://github.com/eljamm/nixpkgs/commit/597eda44df1ce84786a26a51955fbdcb7c28b755)).

This will also make it easier to distinguish between addon inputs (vs having one big input list) and would be better for overriding a single addon's inputs, if needed.
