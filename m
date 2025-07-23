From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: init at 361
Date: Wed, 23 Jul 2025 17:56:12 +0000
Message-ID: <423177.rc2226278137@nixpkgs.nixlore.dev>
In-Reply-To: <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
References: <423177@nixpkgs.nixlore.dev> <423177.patch.82ec74d15ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423177#discussion_r2226278137
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    install -Dm755 $out/lib/gogh.sh $out/bin/${finalAttrs.meta.mainProgram}
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace $out/lib/*.sh \
> +      --replace 'python3' '${rustpython}/bin/rustpython'

```suggestion
      --replace 'python3' '${lib.getExe rustpython}'
```
