From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir: build doesn't include source code for standard library
Date: Fri, 04 Jul 2025 21:22:47 +0000
Message-ID: <422529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422529
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using an LSP such as elixir-ls, it is convenient to be able to look up the source code for built-in functions. With elixir and elixir-ls, that works well for erlang functions, such as `:rand.bytes(1)`, but not for Elixir, such as `Enum.map`. The error message I get is the dreaded `No definitions found for: LSP identifier at point`.

According to [this comment](https://github.com/elixir-lsp/elixir-ls/issues/1098#issuecomment-2147864269), that is because the following Elixir expression does not point to a directory containing the source files of the Elixir standard library:

```elixir
Kernel.module_info(:compile)[:source] |> Path.join("..") |> Path.expand
```

And indeed, if I execute that line of code I get `"/build/source/lib/elixir/lib"`, which doesn't exist.

Side note: The other expression in that comment does lead to a directory containing the source files for Erlang's standard library, explaining why `:rand.bytes` worked.

I'm wondering what it would take to get the elixir from nixpkgs to include the source code of the standard library?

### Steps to reproduce

In an `iex` buffer:

```elixir
Kernel.module_info(:compile)[:source] |> Path.join("..") |> Path.expand
```

### Expected behaviour

The path to a directory containing the source code for the standard library.

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
^B - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nix2105-21.05, nixos, nixos-unstable"`
 - channels(munksgaard): `""`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`
```

### Notify maintainers

@NixOS/beam 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422529
