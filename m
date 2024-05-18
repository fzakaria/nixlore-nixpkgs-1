From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filterpath: init at 1.0.1
Date: Sat, 18 May 2024 12:08:21 +0000
Message-ID: <311898.rc1605778000@nixpkgs.nixlore.dev>
In-Reply-To: <311898.rc1605314778@nixpkgs.nixlore.dev>
References: <311898@nixpkgs.nixlore.dev> <311898.rc1605314778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311898#discussion_r1605778000
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "Sigmanificient";
> +    repo = "filterpath";
> +    rev = finalAttrs.version;
> +    hash = "sha256-vagIImWQQRigMYW12lw+Eg37JJ2yO/V5jq4wD3q4yy8=";
> +  };
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc}/bin/cc"

> I think it may be better to use `lib.getExe`

No. It's `stdenv.buildPlatform.cc`, which should already be provided in stdenv.
