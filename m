From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add CUDA contributing section
Date: Mon, 09 Jun 2025 16:58:37 +0000
Message-ID: <414612.rc2136084172@nixpkgs.nixlore.dev>
In-Reply-To: <414612.patch.91e91bc5963b@nixpkgs.nixlore.dev>
References: <414612@nixpkgs.nixlore.dev> <414612.patch.91e91bc5963b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414612#discussion_r2136084172
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -256,3 +256,28 @@ services:
> [...]
> +
> +### `passthru.testers` {#cuda-testing-packages-passthru-testers}
> +
> +The `passthru.testers` attribute set exists to allow running tests outside the Nix sandbox. There are a number of reasons why this is useful:
> +
> +- The test, when wrapped with utilities like `nixGL` or `nix-gl-host`, can be run on non-NixOS systems.
> +- The test has network access patterns which are difficult or impossible to sandbox.
> +- The test produces output which is not deterministic, such as timing information.

I stumbled over this a bit and had to re-read a few times. Does this capture what you wanted to say?

```suggestion
The `passthru.testers` attribute set exists to allow running tests outside the Nix sandbox. There are a number of reasons why this is useful, since such a test:

- When wrapped with utilities like `nixGL` or `nix-gl-host`, can be run on non-NixOS systems.
- Has network access patterns which are difficult or impossible to sandbox.
- Is free to produce output which is not deterministic, such as timing information.
```

What was confusing is that you were talking about "tests" and then suddenly "the test" (which?), and then there was a mix between things that can be done (wrapping and network access), or where it's useful to have an impure test (when a test produces non-deterministic output).
