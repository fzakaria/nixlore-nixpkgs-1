From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/stdenv: rewrite manual build procedure to be closer to an auto-build
Date: Sun, 22 Oct 2023 23:51:10 +0000
Message-ID: <262137.rc1367993543@nixpkgs.nixlore.dev>
In-Reply-To: <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
References: <262137@nixpkgs.nixlore.dev> <262137.patch.8f9e7321f312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262137#discussion_r1367993543
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -101,25 +101,62 @@ genericBuild
> [...]
> +This method may have some inconsistencies in environment variables and behaviour compared to a normal build within the [Nix build sandbox](https://nixos.org/manual/nix/unstable/language/derivations#builder-execution).
> +The following is a non-exhaustive list of such differences:
> +
> +- `TMP`, `TMPDIR`, and similar variables likely point to non-empty directories that the build might conflict with files in.
> +- Output store paths are not writable, so the variables for outputs need to be overridden to writable paths.
> +- Other environment variables may be inconsistent with a `nix-build` either due to `nix-shell`'s initialization script or due to the use of `nix-shell` without the `--pure` option.
> +
> +If the build fails differently inside the shell than in the sandbox, consider using [breakpointHook](#breakpointhook) and invoking a `nix-build` instead.

```suggestion
If the build fails differently inside the shell than in the sandbox, consider using [`breakpointHook`](#breakpointhook) and invoking `nix-build` instead.
```
