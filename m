From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Fri, 01 Nov 2024 15:20:31 +0000
Message-ID: <303209.rc1825948275@nixpkgs.nixlore.dev>
In-Reply-To: <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev> <303209.patch.d06e443656b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#discussion_r1825948275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminusdb/package.nix b/pkgs/by-name/te/terminusdb/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +  jwt_io = fetchFromGitHub {
> +    owner = "terminusdb-labs";
> +    repo = "jwt_io";
> +    rev = "v${finalAttrs.jwtVersion}";
> +    hash = "sha256-J1FlKVGDVrnBXXvPK9VIcxHwlFDcZyQ1iorS4ornIOc=";
> +    postFetch = ''
> +      # Remove the `jwks_endpoint` test that requires internet access
> +      sed -i '84,89d' $out/tests/jwt_io_jwt.plt

We should probably use a patch to not randomly remove other lines on updates
