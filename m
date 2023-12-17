From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 17 Dec 2023 12:06:43 +0000
Message-ID: <271885.rc1429140364@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1429140364
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +    cp -r lifecycle/* $out/bin/
> +
> +    wrapProgram $out/bin/ak \
> +      --prefix PATH : ${lib.makeBinPath [ (python.withPackages (ps: [ps.authentik-django])) proxy ]} \
> +      --set TMPDIR /dev/shm \
> +      --set PYTHONDONTWRITEBYTECODE 1 \
> +      --set PYTHONUNBUFFERED 1
> +  '';

```suggestion
    runHook postInstall
  '';
```
