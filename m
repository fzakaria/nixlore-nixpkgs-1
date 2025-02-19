From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kind-lang: init at 0.1.0.0-unstable-2024-12-09
Date: Wed, 19 Feb 2025 07:06:53 +0000
Message-ID: <371934.rc1961071027@nixpkgs.nixlore.dev>
In-Reply-To: <371934.patch.0d9c02cd8892@nixpkgs.nixlore.dev>
References: <371934@nixpkgs.nixlore.dev> <371934.patch.0d9c02cd8892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371934#discussion_r1961071027
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kind-lang/derivation.nix b/pkgs/by-name/ki/kind-lang/derivation.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "kind-lang";
> +  version = "0.1.0.0";
> +  src = fetchgit {
> +    url = "https://github.com/higherorderco/kind.git";
> +    sha256 = "1g4pikxh42p3hikzyfzf11cs7zd1miaxapyf8pijdcxhpdx7wwl0";
> +    rev = "5cfff210b3aeed01ebd73b2364cf9e5d2df658af";
> +    fetchSubmodules = true;
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "HighOrderCO";
    repo = "Kind";
    rev = "5cfff210b3aeed01ebd73b2364cf9e5d2df658af";
    # <Insert comment on why we need to fetch submodules>
    fetchSubmodules = true;
    hash = "";
  };
```
