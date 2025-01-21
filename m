From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Tue, 21 Jan 2025 15:02:50 +0000
Message-ID: <357608.rc1923889049@nixpkgs.nixlore.dev>
In-Reply-To: <357608.patch.1d049a42f1d2@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.patch.1d049a42f1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1923889049
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipbus-uhal/package.nix b/pkgs/by-name/ip/ipbus-uhal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  patches = [
> +    ./avoid-bin-bash.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    cacert
> +    python3

```suggestion
    (python3.withPackages (ps: [ ps.distutils ps.pybind11 ]))
```
And remove the python stuff below.
