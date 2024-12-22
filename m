From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:49:14 +0000
Message-ID: <330567.rc1894992560@nixpkgs.nixlore.dev>
In-Reply-To: <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.patch.f30794e0d528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894992560
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -192,7 +196,7 @@ let
>                                nixpkgsFun { inherit crossSystem; })
>                                lib.systems.examples;
>  
> -    pkgsLLVM = nixpkgsFun {
> +    pkgsLLVM = if stdenv.hostPlatform.isDarwin then self else nixpkgsFunSub {

I think it would be great, if we ultimately had an interface like this:

```suggestion
pkgsLLVM = nixpkgsFun {
  config = { eval = true; hydra = false; };
  ...
}
```

Thus we could define those properties in exactly one location - right where we define the package set.

And then everything else should just work off of that.
