From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 18 Jul 2024 15:05:51 +0000
Message-ID: <327902.rc1683016837@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682964845@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682964845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1683016837
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "mingtest";
> +  version = "0.1.9-4";
> +  src = fetchFromGitHub {
> +    owner = "craflin";
> +    repo = "mingtest";
> +    rev = "b6af8ada0908ea855a563ef43d5543bab8512d7d";

Something like this 

```
mkDerivation (finalAttrs: {
  version = "1.2.3";
  src = fetchFromGitHub {
    repo = finalAttrs.pname;
    rev = "v${finalAttrs.version}"; 
    hash = "..some literal hash..";
  };
  ... ;
})
```
