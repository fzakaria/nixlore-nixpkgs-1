From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make the autobpm plugin depend on librosa
Date: Sun, 15 Sep 2024 15:49:42 +0000
Message-ID: <340185.c2351649615@nixpkgs.nixlore.dev>
In-Reply-To: <340185@nixpkgs.nixlore.dev>
References: <340185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340185#issuecomment-2351649615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm so I tested it locally, and `resampy` is a `nativeCheckInputs` dependency of `librosa`, so I assume it is an optional dependency, and in the case of beets' `autobpm` plugin, it is needed. I revised the patch to add both, and it worked for me locally - it does something different to add `resampy` via a `nix-shell` hook like that, v.s adding it alongisde `librosa`, as the later adds all the propagated dependencies of `resampy` as well.

Feel free to verify it works for you as well, I will merge it myself in a few hours either way.
