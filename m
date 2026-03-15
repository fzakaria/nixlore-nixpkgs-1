From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Sun, 15 Mar 2026 15:50:48 +0000
Message-ID: <423945.rc2936923836@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2936923836
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    "-DREGINA_INSTALL_TYPE=XDG"
> +    "-DPYLIBDIR=${placeholder "out"}/${python3.sitePackages}"
> +  ]
> +  ++ lib.optionals highDim [ "-DHIGHDIM=1" ];
> +

```suggestion
  preCheck = ''
    patchShebangs --build \
      ../utils/testsuite/runtest.sh utils/testsuite/{genout,testall} python/{regina-python,testsuite/test*}
  '';
```
This `patchShebangs` step is only needed when running the tests.
