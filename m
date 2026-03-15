From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 15 Mar 2026 14:22:46 +0000
Message-ID: <423945.rc2936802136@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2936802136
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    substituteInPlace python/regina/CMakeLists.txt \
> +      --replace-fail '$ENV{DESTDIR}''${Python_SITELIB}' "${placeholder "out"}/${python3.sitePackages}"
> +    patchShebangs utils/testsuite/*.{in,test,sh} python/testsuite/test*.in python/regina-python.in
> +  '';
> +
> +  cmakeFlags = [
> +    "-DREGINA_INSTALL_TYPE=XDG"
> +    "-DPYLIBDIR=${placeholder "out"}/${python3.sitePackages}"

```suggestion
```
It looks like setting `PYLIBDIR` has no effect when `REGINA_INSTALL_TYPE=XDG`: https://github.com/regina-normal/regina/blob/regina-7.4.1/python/regina/CMakeLists.txt#L48
