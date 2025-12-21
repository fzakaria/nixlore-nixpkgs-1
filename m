From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Sun, 21 Dec 2025 11:37:04 +0000
Message-ID: <396619.c3678715493@nixpkgs.nixlore.dev>
In-Reply-To: <396619@nixpkgs.nixlore.dev>
References: <396619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396619#issuecomment-3678715493
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wlcx Upstream released 1.2.0 with support for zig 0.15, so we can get this going!

Earlier this year I made [my own package](https://github.com/GeoffreyFrogeye/nixpkgs/commit/bc0e8ee7d08241e8fbcb5e13a7abb445329e5644) before realizing you already did the work 🙈. I guess we can compare notes and see what works best?

The main difference I see is that you used https://github.com/Cloudef/zig2nix and I used https://github.com/nix-community/zon2nix . The latter is in nixpkgs, seems more used for packages there, and generates smaller code. Maybe it would be best to use it?

I think this is probably related to the above:
- You use the `build.zig.zon.nix` in `postsPatch`, I use it in `zigBuildFlags`
- I could make some `buildInputs` not `native`

You also have two extra dependencies: `fontconfig` and `freetype`. I'm pretty sure mine worked fine without, so maybe those are optional and I missed them, or maybe the different build method makes it we don't need it?

The version check hook you have is neat, I did not know this was a thing!

Oh, and I also made [an update script](https://github.com/GeoffreyFrogeye/nixpkgs/commit/bc0e8ee7d08241e8fbcb5e13a7abb445329e5644#diff-a1d50c8523e83bfc0cb8e146777ad8b0962adfdaaacc611676f74d30614ac060) (which I now notice, I probably forgot to add a corresponding `passthru.updateScript`). Feel free to steal that. That and the rest really, none of this is my original creation anyways, it's mostly pieces I took from elsewhere in nixpkgs 😅.

I'm also happy to be added as a package maintainer!
