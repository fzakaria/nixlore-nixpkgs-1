From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost184: init at 1.84.0
Date: Wed, 10 Jan 2024 18:47:07 +0000
Message-ID: <274393.rc1447790870@nixpkgs.nixlore.dev>
In-Reply-To: <274393.patch.045d203df8d6@nixpkgs.nixlore.dev>
References: <274393@nixpkgs.nixlore.dev> <274393.patch.045d203df8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274393#discussion_r1447790870
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/1.84.nix b/pkgs/development/libraries/boost/1.84.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +  src = fetchurl {
> +    urls = [
> +      "mirror://sourceforge/boost/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
> +      "https://boostorg.jfrog.io/artifactory/main/release/${version}/source/boost_${builtins.replaceStrings ["."] ["_"] version}.tar.bz2"
> +    ];
> +    # SHA256 from http://www.boost.org/users/history/version_1_84_0.html
> +    sha256 = "6478edfe2f3305127cffe8caf73ea0176c53769f4bf1585be237eb30798c3b8e";

The hash equals the the one in 1.83.0

https://github.com/NixOS/nixpkgs/blob/bef4effb3d376227e10885deb0ef4529602c28bc/pkgs/development/libraries/boost/1.83.nix#L12

Please update it, since it now builds 1.83.0 by pulling the source from the cache
