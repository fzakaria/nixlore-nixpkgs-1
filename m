From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syspower: init at 0-unstable-2024-12-12
Date: Tue, 10 Dec 2024 03:56:10 +0000
Message-ID: <363716.rc1877249987@nixpkgs.nixlore.dev>
In-Reply-To: <363716.patch.17ffb6015fa1@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev> <363716.patch.17ffb6015fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716#discussion_r1877249987
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -D -t $out/bin syspower
> +    install -D -t $out/lib libsyspower.so
> +    install -D -t $out/share/sys64/power config.conf style.css
> +    wrapProgram $out/bin/syspower --prefix LD_LIBRARY_PATH : $out/lib
> +  '';

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];

  postFixup = ''
    wrapProgram $out/bin/syspower --prefix LD_LIBRARY_PATH : $out/lib
  '';
```

Upstream provides a `make install` target mkDerivation will automatically use if we help it

Wrapping programs also generally goes into the fixupPhases
