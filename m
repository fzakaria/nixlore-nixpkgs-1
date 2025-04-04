From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2025-02-13 -> 2025-04-02
Date: Fri, 04 Apr 2025 19:59:18 +0000
Message-ID: <395699.c2779626356@nixpkgs.nixlore.dev>
In-Reply-To: <395699@nixpkgs.nixlore.dev>
References: <395699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395699#issuecomment-2779626356
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh that's why there are duplicates. I'm guessing this is because it's `erlang_language_platform` in all-packages.nix, but `erlang-language-platform` in by-name, so there are duplicate packages. I would recommend picking one (probably hyphenated) and removing the other.

So, remove the entire `erlang_language_platform` from all-packages.nix, and add it to `pkgs/top-level/aliases.nix` with a throw pointing to `erlang-language-platform`. There's not much value in having both IMO.

Feel free to ping me for review.
