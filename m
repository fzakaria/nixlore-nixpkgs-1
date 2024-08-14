From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polaris: fetch cargo.lock update
Date: Wed, 14 Aug 2024 07:51:40 +0000
Message-ID: <334422.rc1716465770@nixpkgs.nixlore.dev>
In-Reply-To: <334422.patch.9405132ea0b8@nixpkgs.nixlore.dev>
References: <334422@nixpkgs.nixlore.dev> <334422.patch.9405132ea0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334422#discussion_r1716465770
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -30,7 +31,15 @@ rustPlatform.buildRustPackage rec {
>      '';
>    };
>  
> -  cargoHash = "sha256-+4WN6TTIzVu3Jj0SfPq2jnYh0oWRo/C4qDMeJLrj1kk=";
> +  cargoPatches = [
> +    (fetchpatch { # https://github.com/agersant/polaris/pull/213
> +      name = "bump-time-crate.patch";
> +      url = "https://github.com/agersant/polaris/pull/213/commits/c1ef061c6913a9169e6daca7f49e51971298604e.patch";

Please use the upstream commit:

```suggestion
      url = "https://github.com/agersant/polaris/commit/f625c57d203bdd3f2d7fcd99ccce1032f04d9b91.patch";
```
