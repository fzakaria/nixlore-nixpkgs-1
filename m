From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imposm: init at 0.12.0
Date: Tue, 07 May 2024 08:14:16 +0000
Message-ID: <309062.rc1592003198@nixpkgs.nixlore.dev>
In-Reply-To: <309062.patch.60c34eeaebd2@nixpkgs.nixlore.dev>
References: <309062@nixpkgs.nixlore.dev> <309062.patch.60c34eeaebd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309062#discussion_r1592003198
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imposm/package.nix b/pkgs/by-name/im/imposm/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Imposm imports OpenStreetMap data into PostGIS";
> +    homepage = "https://imposm.org/";
> +    license = licenses.apsl20;
> +    maintainers = with maintainers; [ sikmir ];
> +  };

```suggestion
    mainProgram = "imposm";
  };
```

> `meta.mainProgram` must be set to the name of the executable which facilitates the primary function or purpose of the package, if there is such an executable in $bin/bin/ (or $out/bin/, if there is no "bin" output).

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

It should be set `meta.mainProgram`.
