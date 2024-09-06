From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Fri, 06 Sep 2024 21:41:30 +0000
Message-ID: <339197.rc1747747337@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1747747337
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,102 @@
> [...]
> -  nextflow =
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {
>    pname = "nextflow";
> -  version = "22.10.6";
> +  version = "24.08.0-edge";
>  
>    src = fetchurl {

```suggestion
  src = fetchFromGitHub {
    rev = "6e866ae81ff3bf8a9729e9dbaa9dd89afcb81a4b";
    owner = "nextflow-io";
    repo = "nextflow";
```

Make sure to regenerate the hash, just in case
