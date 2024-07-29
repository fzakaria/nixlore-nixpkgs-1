From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sratoolkit: 2.11.3 -> 3.1.1, build from source
Date: Mon, 29 Jul 2024 16:28:58 +0000
Message-ID: <326174.rc1695524503@nixpkgs.nixlore.dev>
In-Reply-To: <326174.patch.ac4f160f787f@nixpkgs.nixlore.dev>
References: <326174@nixpkgs.nixlore.dev> <326174.patch.ac4f160f787f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326174#discussion_r1695524503
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncbi-vdb/package.nix b/pkgs/by-name/nc/ncbi-vdb/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ncbi-vdb";
> +  version = "3.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ncbi";
> +    repo = "ncbi-vdb";
> +    rev = finalAttrs.version;

```suggestion
    rev = "refs/tags/${finalAttrs.version}";
```
