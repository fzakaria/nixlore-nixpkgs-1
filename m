From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: expose tag/release changelogs in meta
Date: Thu, 20 Feb 2025 00:21:46 +0000
Message-ID: <383154.rc1962568645@nixpkgs.nixlore.dev>
In-Reply-To: <383154.patch.1ff925f85b34@nixpkgs.nixlore.dev>
References: <383154@nixpkgs.nixlore.dev> <383154.patch.1ff925f85b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383154#discussion_r1962568645
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -1,97 +1,165 @@
> [...]
> +      }
> +      // lib.optionalAttrs (position != null) {
> +        # to indicate where derivation originates, similar to make-derivation.nix's mkDerivation
> +        position = "${position.file}:${toString position.line}";
> +      }
> +      // lib.optionalAttrs (tag != null) {
> +        # GitHub exposes tag/release descriptions suitable for referencing
> +        changelog = meta.changelog or "${baseUrl}/releases/tag/${tag}/CHANGELOG.md";

```suggestion
        changelog = meta.changelog or "${baseUrl}/releases/tag/${tag}/CHANGELOG.md" or null;
```

This enables `meta = { ...; inherit (finalAttrs.src) changelog; ... };` which is guaranteed to not clobber `unsafeGetAttrPos`, while still allowing `src` to be overridden to use `rev`
