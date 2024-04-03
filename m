From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] replaceVars: init
Date: Wed, 03 Apr 2024 20:54:35 +0000
Message-ID: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an attempt at making [an easy-to-use variant](https://github.com/NixOS/nixpkgs/pull/300322#issuecomment-2033356590) of `pkgs.substitute` that suffers from none of [the pitfalls of `substituteAll`](https://github.com/NixOS/nixpkgs/issues/237216). It's named `replaceVars` since this isn't the unrelated concept of [Nix substitution](https://nixos.org/manual/nix/stable/glossary#gloss-substituter).

## Motivating transformation

From `pkgs/applications/audio/curseradio/default.nix`:

```
  patches = [
    (substituteAll {
      src = ./mpv.patch;
      inherit mpv;
    })
  ];
```

Into something like this, after `nixfmt` has its way:

```
  patches = [
    (replaceVars ./mpv.patch { inherit mpv; })
  ];
```

According to a quick grep, there's around 340 of these throughout the codebase, making up the majority of the roughly 430 uses of `substituteAll`.

Simple cases:
- `rg -A1 --no-heading --no-filename --no-line-number -tnix -F '(substituteAll {' | rg -F 'src = ./' | wc -l`

All cases:
- `rg --no-heading --no-filename --no-line-number -tnix -F 'substituteAll {' | wc -l`

### Goals

1. **Textually shorter than `substituteAll`** for the majority case, where the thing being replaced lives in the repository rather that acquired through a fetcher or part of a more complicated substitution pipeline.
2. **Uses `--replace-fail` exclusively.** I think the ergonomics of normal-looking names in the `.nix` files makes me want to continue the `name` to `@name@` substitution throughout the codebase.
3. **Has a `checkPhase`**: when there are remaining `@...@` tokens in the output, will fail. This would be wrong for the general-purpose `substitute` function but net positive for the patch substitution use case. This is the main reason for wanting `--replace-fail` exclusively.
4. **Has a name that reflects its main use case.** The name I initially chose, `substituteAttrs`, didn't hit this mark. Perhaps `replaceVars` might.
5. **Clean separation of derivation attrs and replacement attrs.** The attrsets for the derivation itself and the attrset for the substitutions cannot be confused. This is the sin that `substituteAll` commits.

## Description of changes

- [x] Introduce `replaceVars` function.
- [x] Test it

## Things done

- [x] Added tests in `pkgs/test/replace-vars/default.nix` (run with `nix-build -A test.replaceVars`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/301350
base-commit: 19eb7c5fcb4bbc5a5c8b22fcfb8eb65a091cb740
