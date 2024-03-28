From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Thu, 28 Mar 2024 10:06:32 +0000
Message-ID: <296127.rc1542638389@nixpkgs.nixlore.dev>
In-Reply-To: <296127.patch.2d76120d0cbc@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.patch.2d76120d0cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1542638389
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +  unpackPhase = ''
> +    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out
```
