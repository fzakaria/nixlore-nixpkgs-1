From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir: build doesn't include source code for standard library
Date: Mon, 07 Jul 2025 15:17:02 +0000
Message-ID: <422529.c3045589316@nixpkgs.nixlore.dev>
In-Reply-To: <422529@nixpkgs.nixlore.dev>
References: <422529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422529#issuecomment-3045589316
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's where we're improperly setting `deterministic` builds: https://github.com/NixOS/nixpkgs/blob/81f3c6522818238b064db50b9b38eb08f0125b02/pkgs/development/interpreters/elixir/generic-builder.nix#L86-L90

It seems it should be `ERL_COMPILER_OPTIONS`, which is what we use correctly in mixRelease https://github.com/NixOS/nixpkgs/blob/81f3c6522818238b064db50b9b38eb08f0125b02/pkgs/development/beam-modules/mix-release.nix#L135-L139

The elixir-ls way of detecting the source feels a bit fragile, and clearly doesn't support deterministic builds, which is officially supported by Elixir. I would hope elixir-ls could offer a better solution. Even using the erlang code detection route would be a good start, but we're still not copying `src` (or elixir's build isn't).

```
iex(6)> :code.get_object_code(Elixir.Enum) |> elem(2) |> Path.join("../../src") |> Path.expand
"/nix/store/6d2bh4785i53z8i2m8bizrygjzyf3sl5-elixir-1.16.3/lib/elixir/lib/elixir/src"
```
