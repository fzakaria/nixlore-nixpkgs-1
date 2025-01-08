From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windsend-rs: init at 1.4.9
Date: Wed, 08 Jan 2025 18:44:51 +0000
Message-ID: <372189.rc1907642180@nixpkgs.nixlore.dev>
In-Reply-To: <372189.patch.86d2439b0952@nixpkgs.nixlore.dev>
References: <372189@nixpkgs.nixlore.dev> <372189.patch.86d2439b0952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372189#discussion_r1907642180
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windsend-rs/package.nix b/pkgs/by-name/wi/windsend-rs/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libayatana-appindicator
> +        ]
> +      }
> +
> +    runHook postFixup
> +  '';

```suggestion
  postFixup = ''
    patchelf --add-rpath ${lib.makeLibraryPath [ libayatana-appindicator ]} $out/bin/wind_send
  '';
```
