From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Thu, 16 May 2024 19:20:08 +0000
Message-ID: <310701.rc1603924096@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1603786394@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1603786394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1603924096
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "zotify-dev";
> +    repo = "zotify";
> +    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";
> +    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace ./setup.cfg --replace-fail "protobuf==3.20.1" "protobuf"

You need to add `python3Packages.pythonRelaxDepsHook` to `nativeBuildInputs` and set `pythonRelaxDeps = [ "protobuf" ];`
