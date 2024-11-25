From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 25 Nov 2024 15:14:36 +0000
Message-ID: <357608.rc1856792901@nixpkgs.nixlore.dev>
In-Reply-To: <357608.r2458715870@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.r2458715870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1856792901
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildInputs = [
> +    bash
> +    cacert
> +    boost
> +    pugixml
> +    python311
> +    python311Packages.pybind11
> +  ];

Roughly speaking, `nativeBuildInputs` is for packages that would be used by the system that's *building* the package during the build process, while `buildInputs` is packages that would be used by the package itself.

(Also, `bash` is already included in all build environments, so there's no need to add it here)

```suggestion
  nativeBuildInputs = [
    cacert
    python311
  ];
  buildInputs = [
    boost
    pugixml
    python311.pkgs.pybind11
  ];
```
