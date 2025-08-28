From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Thu, 28 Aug 2025 16:12:28 +0000
Message-ID: <423945.rc2307899126@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2307899126
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    "-DREGINA_INSTALL_TYPE=XDG"
> +    "-DPython_EXECUTABLE=${python3.interpreter}"
> +    "-DPython_SITELIB=${python3.sitePackages}"
> +    "-DPYLIBDIR=${placeholder "out"}/${python3.sitePackages}"
> +    "-DCMAKE_POLICY_DEFAULT_CMP0153=OLD"
> +  ]
> +  ++ lib.optionals highDim [ "-DHIGHDIM=1" ];
> +

```suggestion

  preFixup = ''
    qtWrapperArgs+=(--set-default REGINA_PYLIBDIR "$out/${python3.sitePackages}")
  '';
  
  postFixup = ''
    # wrapQtAppsHook ignores files that are non-ELF executables
    wrapProgram $out/bin/regina-python \
      --set-default REGINA_PYLIBDIR $out/${python3.sitePackages}
  '';

```
