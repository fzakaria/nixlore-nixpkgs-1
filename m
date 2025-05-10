From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Sat, 10 May 2025 21:07:20 +0000
Message-ID: <388656.rc2083290577@nixpkgs.nixlore.dev>
In-Reply-To: <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev> <388656.patch.d0bb787cfda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#discussion_r2083290577
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "trawl";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandptel";

I dont think we should be using a fork to declare the package. It seems that lot of the changes done can be done using the following:
```
substituteInPlace trawld{,db}/src/{lib,parser}.rs \
    --replace "/usr/bin/cpp" "${lib.getExe' "cpp" package-of-cpp}"
```
(`cpp` seems present in `gcc` package, maybe can be retrieved from stdenv?)
