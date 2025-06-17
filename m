From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Tue, 17 Jun 2025 07:05:14 +0000
Message-ID: <414495.c2979185079@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2979185079
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elm compiler is using TLS in client code connecting to server running on https://package.elm-lang.org/ The main point of downgrade is to make it compatible with the server.

For hardcode nix users this might not be a big problem. If you're using nix to build your elm you're probably using [elm2nix](https://github.com/cachix/elm2nix) and don't need to use elm binary to fetch dependecies.

Long term elm users might not run into issues either. Elm has a local cache located in `$ELM_HOME` which by default is `$HOME/.elm` and another project specific caching layer in `elm-stuff` directories. Only if you don't have these caches it will try to connect to the server.

Downgrade of this library as you can see is local specifically to the elm package. It doesn't leak anywhere. It's not specific to nixpkgs version. Official binaries, homebrew etc all have the tls 1.* code.

Regarding maintenance - It's fair to say that elm is some 6 years old at this point. But it's still used heavily - including by http://search.nixos.org
