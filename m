From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Thu, 01 Feb 2024 22:55:22 +0000
Message-ID: <283431.rc1475275256@nixpkgs.nixlore.dev>
In-Reply-To: <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.patch.a64183fc085d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1475275256
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    substituteInPlace gsc.c --replace '/usr/share/GSC' \\
> +      '${placeholder "out"}/share/GSC'
> +  ";
> +
> +  cmakeFlags = [ "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://heasarc.gsfc.nasa.gov/w3browse/all/gsc.html";

```suggestion
    homepage = "https://gsss.stsci.edu/Catalogs/Catalogs.htm";
```
The `nasa.gov` site states
> The STScI Website provides more complete details of the various GSC versions
