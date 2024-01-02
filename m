From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Tue, 02 Jan 2024 23:17:46 +0000
Message-ID: <278362.rc1439939196@nixpkgs.nixlore.dev>
In-Reply-To: <278362.patch.5f58599e5915@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev> <278362.patch.5f58599e5915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#discussion_r1439939196
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldwarden/package.nix b/pkgs/by-name/go/goldwarden/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [libfido2];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/goldwarden \
> +      --suffix PATH: ${lib.makeBinPath [dbus pinentry]}
> +
> +    mkdir -p $out/usr/share/polkit-1/actions/

```suggestion
```
`install -D` already handles this
