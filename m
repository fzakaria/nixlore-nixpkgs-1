From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Mon, 12 Feb 2024 09:37:33 +0000
Message-ID: <285338.rc1485926431@nixpkgs.nixlore.dev>
In-Reply-To: <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1485926431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-9LAR+1MdT2YjsPAvmSIdiBTqUh5WYdJuREzLYHRMIMw=";
> +  };
> +in
> +python3Packages.buildPythonPackage {
> +  inherit pname version src;
> +
> +  propagatedBuildInputs = with python3Packages; [

I am surprised that https://github.com/paulgazz/kmax/blob/v4.5.2/setup.py#L47-L48 is not validated and we don't need to remove it. Same with enum34 but if it works 🤷🏼
