From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 20:40:09 +0000
Message-ID: <305026.c2101393702@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2101393702
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> architecture specific hashes shouldn't be needed if the `--force` flag is passed to `pnpm install` in the deps derivation. i would do that instead to avoid future work

This is not the full story. Like in https://github.com/NixOS/nixpkgs/pull/290715, you also need to set the following config option for the `pnpmDeps`/`pnpm-deps` derivation:

```sh
# Some packages produce platform dependent outputs. We do not want to cache those in the global store
pnpm config set side-effects-cache false
```
