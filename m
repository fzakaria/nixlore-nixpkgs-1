From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 24.4 -> 25.1
Date: Mon, 07 Apr 2025 21:58:21 +0000
Message-ID: <392677.rc2032067525@nixpkgs.nixlore.dev>
In-Reply-To: <392677.patch.6536fe5c55c2@nixpkgs.nixlore.dev>
References: <392677@nixpkgs.nixlore.dev> <392677.patch.6536fe5c55c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392677#discussion_r2032067525
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -24,34 +23,33 @@
> [...]
> -                'SET(CMAKE_INSTALL_PREFIX "${placeholder "out"}/Applications/Stellarium.app/Contents")'
> -    substituteInPlace src/CMakeLists.txt \
> -      --replace "\''${_qt_bin_dir}/../" "${qtmultimedia}/lib/qt-6/"
> -  '';
> +  postPatch =
> +    ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace 'CPMAddPackage(NAME md4c' \

```suggestion
        --replace-fail 'CPMAddPackage(NAME md4c' \
```
