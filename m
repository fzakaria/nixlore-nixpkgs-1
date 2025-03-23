From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apriltag: init at v3.4.3
Date: Sun, 23 Mar 2025 10:32:29 +0000
Message-ID: <392308.rc2009072267@nixpkgs.nixlore.dev>
In-Reply-To: <392308.patch.502cf1e0ab24@nixpkgs.nixlore.dev>
References: <392308@nixpkgs.nixlore.dev> <392308.patch.502cf1e0ab24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392308#discussion_r2009072267
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +let
> +  opencv4WithGtk = opencv4.override {
> +    enableGtk2 = true; # For GTK2 support
> +    enableGtk3 = true; # For GTK3 support
> +  };
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Nit: `stdenv.mkDerivation` supports a new pattern for recursively accessing its own values. Switching to that pattern will avoid some [common pitfalls regarding recursive attribute sets](https://nix.dev/guides/best-practices#recursive-attribute-set-rec). You'll then be able to access this derivations values by prefixing them with `finalAttrs`, like this:
```nix
{
  tag = "v${finalAttrs.version}"
}
```
Don't forget the closing parenthesis at the end of the file.
