From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir: build doesn't include source code for standard library
Date: Mon, 07 Jul 2025 14:52:58 +0000
Message-ID: <422529.c3045509379@nixpkgs.nixlore.dev>
In-Reply-To: <422529@nixpkgs.nixlore.dev>
References: <422529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422529#issuecomment-3045509379
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't yet found how to update the path to the source that compile uses, but I did notice that elixir supports a flag for deterministic builds. Our current logic doesn't seem to be properly settings this flag, so the builds aren't currently deterministic. Fixing that yielded a different structure for `:compile`:

```elixir
iex(1)> Kernel.module_info(:compile)
[version: ~c"8.6.1"]
```

This is nice because it drops all the build environment info, and is probably what we want, but this seems to be problematic for elixir-ls:

https://github.com/elixir-lsp/elixir-ls/issues/1197
