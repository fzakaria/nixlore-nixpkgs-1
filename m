From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Wed, 27 Aug 2025 20:03:58 +0000
Message-ID: <423945.rc2305179972@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2305179972
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    substituteInPlace python/regina/CMakeLists.txt \
> +      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' \
> +      "${placeholder "out"}/${python3.sitePackages}"
> +    substituteInPlace python/regina-python.in \
> +      --replace-fail "my \$python_lib_dir = '''" \
> +      "my \$python_lib_dir = '${placeholder "out"}/${python3.sitePackages}'"
> +    patchShebangs utils/testsuite/*.{in,test,sh} python/testsuite/test*.in python/regina-python.in
> +  '';

```suggestion
  ''
  + lib.optionalString stdenv.buildPlatform.isDarwin ''
    substituteInPlace utils/testsuite/runtest.sh \
      --replace-fail "\`locale charmap 2>/dev/null\`" "UTF-8"
  '';
```
One of the tests was [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.423945&attempt_id=1198a7c7-6c96-4c2c-be66-353282d777ec) on Darwin, hopefully this fixes that?
