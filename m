From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Wed, 19 Mar 2025 13:41:20 +0000
Message-ID: <389523.rc2003360391@nixpkgs.nixlore.dev>
In-Reply-To: <389523.patch.64e07521ccd9@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev> <389523.patch.64e07521ccd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523#discussion_r2003360391
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
> @@ -79,7 +79,7 @@ let
>          owner = "erlang-ls";
>          repo = "yamerl";
>          rev = "9a9f7a2e84554992f2e8e08a8060bfe97776a5b7";
> -        sha256 = "1gb44v27paxwxm443m5f554wiziqi2kd300hgjjdg6fyvy3mvhss";

This comes from a generator, one that I did not previously include.

https://github.com/NixOS/nixpkgs/blob/98f41c4a46642a095d14b7b1eaccead52ade740b/pkgs/development/beam-modules/erlang-ls/default.nix#L88

https://github.com/erlang-nix/rebar3_nix/blob/a9c8a6948bb88a718dbc7b62b9674b558e566633/src/rebar3_nix_lock_prv.erl#L27

Without changing that generator, erlang-ls (and maybe others) will revert what you've done here on next update.
