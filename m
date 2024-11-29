From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Fri, 29 Nov 2024 03:29:00 +0000
Message-ID: <333546.rc1862889567@nixpkgs.nixlore.dev>
In-Reply-To: <333546.rc1848699911@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.rc1848699911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r1862889567
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,44 @@
> [...]
> +    repo = "Stats";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-WjDg4urTLtQczM4qEco8IoVaYaXAKAS7gOuMsCrkRhc=";
>    };
>  
> -  sourceRoot = ".";
> +  nativeBuildInputs = [
> +    apple-sdk

SDKs also go in `buildInputs` not `nativeBuildInputs` (unless you’re using an SDK for a `depsBuildBuild` compiler, which isn’t the case here).
