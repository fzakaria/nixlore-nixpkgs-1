From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.12.6 -> 2.13.1; add fish completions
Date: Sun, 24 Nov 2024 17:15:40 +0000
Message-ID: <358264.rc1855496102@nixpkgs.nixlore.dev>
In-Reply-To: <358264.patch.7bdcb64af8b6@nixpkgs.nixlore.dev>
References: <358264@nixpkgs.nixlore.dev> <358264.patch.7bdcb64af8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358264#discussion_r1855496102
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
> @@ -51,6 +51,7 @@ buildGoModule rec {
>    postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

If you're touching completions anyway, this will fix cross-compilation (see https://nixos.org/manual/nixpkgs/unstable/#installshellfiles), e.g. `nix build .#pkgsCross.aarch64-multiplatform.argocd`. You will also need to add `stdenv` to the arguments at the top.
