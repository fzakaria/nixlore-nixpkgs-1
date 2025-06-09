From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: refactor, use nixpkgs tree-sitter grammars
Date: Mon, 09 Jun 2025 14:42:46 +0000
Message-ID: <412169.c2956008315@nixpkgs.nixlore.dev>
In-Reply-To: <412169@nixpkgs.nixlore.dev>
References: <412169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412169#issuecomment-2956008315
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For customization could either:

1. Define it as the function input

```diff
{
  lib,
  fetchFromGitHub,
  rustPlatform,
  git,
  tree-sitter,
  installShellFiles,
  versionCheckHook,
  nix-update-script,
+ grammars ? tree-sitter.withPlugins(_: tree-sitter.allGrammars)
}:
```
Then it can be overridden with `pkgs.helix.override { grammars = [ ... ] }`


Or define it with buildEnv in a similar way to Typst
https://github.com/NixOS/nixpkgs/blob/28b5afc810233dbaccc1241dc023feb0ee0c4afe/pkgs/by-name/ty/typst/with-packages.nix
But that would mean that the default would be no grammars, which I think is probably not a good default.
