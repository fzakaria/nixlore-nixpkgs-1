From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Thu, 13 Feb 2025 00:16:48 +0000
Message-ID: <381588.rc1953586535@nixpkgs.nixlore.dev>
In-Reply-To: <381588.rc1953583173@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev> <381588.rc1953583173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#discussion_r1953586535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
> @@ -34,50 +36,60 @@ buildPythonPackage rec {
> [...]
> +    substituteInPlace skgenome/intersect.py \
> +      --replace-fail "np.string_" "np.bytes_"
>    '';
> 
> -  propagatedBuildInputs = [
> +  dependencies = [
>      biopython
> +    future

I haven't double-checked the test dependencies.
