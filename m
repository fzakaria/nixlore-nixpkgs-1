From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Fri, 22 Mar 2024 07:49:43 +0000
Message-ID: <288072.rc1535170451@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1535170451
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,38 +49,44 @@ stdenv.mkDerivation rec {
> [...]
> +    roms = fetchFromGitHub {
> +      owner = "86Box";
> +      repo = "roms";
> +      rev = "v${finalAttrs.version}";
> +      hash = "sha256-1HtoizO0QIGNjQTW0clzRp40h1ulw55+iTYz12UJSms=";
> +    };
> +  };
> +  postInstall = (lib.optionalString stdenv.isLinux ''

Unnecessary `(` added, already pointed out by @SuperSandro2000 in [this comment](https://github.com/NixOS/nixpkgs/pull/288072/files#r1486462166) and in [my comment](https://github.com/NixOS/nixpkgs/pull/288072/files#r1533394386):

```suggestion
  postInstall = lib.optionalString stdenv.isLinux ''
```
