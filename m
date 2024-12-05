From: "phsb5321" <phsb5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.12.16 -> 0.14.4
Date: Thu, 05 Dec 2024 09:13:35 +0000
Message-ID: <355366.c2519706082@nixpkgs.nixlore.dev>
In-Reply-To: <355366@nixpkgs.nixlore.dev>
References: <355366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355366#issuecomment-2519706082
X-GitHub-Login: phsb5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can checkout this branch of Nixpkgs only for this package with something like the following
> 
> ```nix
> { pkgs, ... }:
> 
> let
>   nixpkgs-gitbutler = fetchTarball "https://github.com/NixOS/nixpkgs/archive/6b2bd7588dfb58281f66c8837e5e5ed92d04862f.tar.gz";
>   gitbutlerPkgs = import nixpkgs-gitbutler {
>     inherit (pkgs.stdenv.hostPlatform) system;
>     inherit (pkgs) config overlays;
>   };
> in
> 
> {
>   environment.systemPackages = [ gitbutlerPkgs.gitbutler ];
> }
> ```
> 
> If you're using Flakes, `nixpkgs-gitbutler` should be an input rather than using `fetchTarball` (though you could still use this in a Flake by passing `--impure`)

---

👋 Thank you for helping me with the Gitbutler setup! That was super helpful.

I have a follow-up question - how did you get/generate the Flake URL (github:nixos/nixpkgs/6b2bd7588dfb58281f66c8837e5e5ed92d04862f) from the PR? I'd love to learn how to do this myself for future PRs 🙏
