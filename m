From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamlfix: fix build
Date: Tue, 11 Feb 2025 10:50:33 +0000
Message-ID: <381031.rc1950624477@nixpkgs.nixlore.dev>
In-Reply-To: <381031.patch.2a7576547647@nixpkgs.nixlore.dev>
References: <381031@nixpkgs.nixlore.dev> <381031.patch.2a7576547647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381031#discussion_r1950624477
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -12,6 +12,17 @@
> [...]
>  }:
> +let
> +  maison143 = maison.overridePythonAttrs (old: rec {
> +    version = "1.4.3";
> +    src = fetchFromGitHub {
> +      owner = "dbatten5";
> +      repo = "maison";
> +      tag = "v{version}";

```suggestion
      tag = "v${version}";
```

Regenerate hash.
