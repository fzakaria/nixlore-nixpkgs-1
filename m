From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tre: 0.8.0 -> 0.9.0
Date: Tue, 21 Jan 2025 14:40:15 +0000
Message-ID: <365785.rc1923851313@nixpkgs.nixlore.dev>
In-Reply-To: <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
References: <365785@nixpkgs.nixlore.dev> <365785.patch.26f9a8662c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365785#discussion_r1923851313
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tre/package.nix b/pkgs/by-name/tr/tre/package.nix
> @@ -1,30 +1,57 @@
> [...]
> -    url = "https://laurikari.net/tre/${pname}-${version}.tar.gz";
> -    sha256 = "1pd7qsa7vc3ybdc6h2gr4pm9inypjysf92kab945gg4qa6jp11my";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "laurikari";
> +    repo = "tre";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
This is the new preferred argument for fetching tags. `rev` should only be used for commits.
