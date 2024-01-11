From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 11 Jan 2024 20:45:11 +0000
Message-ID: <280062.rc1449375813@nixpkgs.nixlore.dev>
In-Reply-To: <280062.patch.6904ffe64345@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.patch.6904ffe64345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1449375813
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -58,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: rec {
>  
>    doCheck = true;
>  
> +  postInstall = lib.optionalString withProjData ''
> +    cp -R ${proj-data}/* $out/share/proj/

```suggestion
    cp --recursive "${proj-data}" "$out/share/proj"
```

- GNU `cp` supports all of `-R, -r, --recursive`, and the last one is the most obvious.
- If I understand correctly `$out/share/proj` doesn't exist at this point, so we can copy the entire directory across. `*` doesn't match dotfiles by default, so this also ensures that we copy *everything.*
- Quote variables for general safety.
