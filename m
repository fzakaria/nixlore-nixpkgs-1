From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmat-oss: fix build on darwin, modernize
Date: Mon, 05 May 2025 00:58:33 +0000
Message-ID: <404123.rc2072762244@nixpkgs.nixlore.dev>
In-Reply-To: <404123.rc2072685369@nixpkgs.nixlore.dev>
References: <404123@nixpkgs.nixlore.dev> <404123.rc2072685369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404123#discussion_r2072762244
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmat-oss/package.nix b/pkgs/by-name/hm/hmat-oss/package.nix
> @@ -3,38 +3,46 @@
> [...]
>    ];
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs =
> +    [
> +      cmake
> +    ]
> +    ++ lib.optionals stdenv.hostPlatforms.idDarwin [

Oh, not sure where that typo came from. fixed!
