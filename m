From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Wed, 18 Jun 2025 05:49:47 +0000
Message-ID: <416177.rc2153697311@nixpkgs.nixlore.dev>
In-Reply-To: <416177.patch.abc9b18038ae@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev> <416177.patch.abc9b18038ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#discussion_r2153697311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -21,25 +21,26 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "denoland";
>      repo = "deno";
>      tag = "v${finalAttrs.version}";
>      fetchSubmodules = true; # required for tests
> -    hash = "sha256-lu3r1v3iB9NIruooRrV9NawUnKqufqlYJQe+Aumgn8E=";
> +    hash = "sha256-l3cWnv2cEmoeecYj38eMIlgqlRjDbtQuc6Q3DmOJoqE=";
>    };

```suggestion
  };
  
  patches = [
    (fetchpatch {
      name = "fix-sigsegv-on-x86_64-unknown-linux-gnu-targets";
      url = "https://github.com/denoland/deno/commit/9dd0e9aa15dfab867c16155aa719a2ed38b23308.patch";
      hash = "";
    })
  ];
```
