From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasthenry: fix build with gcc 14
Date: Thu, 22 May 2025 01:50:07 +0000
Message-ID: <409573.rc2101466687@nixpkgs.nixlore.dev>
In-Reply-To: <409573.patch.afc5cef25629@nixpkgs.nixlore.dev>
References: <409573@nixpkgs.nixlore.dev> <409573.patch.afc5cef25629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409573#discussion_r2101466687
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasthenry/package.nix b/pkgs/by-name/fa/fasthenry/package.nix
> @@ -17,53 +17,42 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "ediloren";
>      repo = "FastHenry2";
> -    rev = "R${version}";
> -    sha256 = "017kcri69zhyhii59kxj1ak0gyfn7jf0qp6p2x3nnljia8njdkcc";
> +    rev = "R${finalAttrs.version}";

```suggestion
    tag = "R${finalAttrs.version}";
```
