From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objects-rotator: init at 0.1.40
Date: Sat, 26 Oct 2024 15:52:27 +0000
Message-ID: <327943.rc1817874838@nixpkgs.nixlore.dev>
In-Reply-To: <327943.patch.bd1d3215a037@nixpkgs.nixlore.dev>
References: <327943@nixpkgs.nixlore.dev> <327943.patch.bd1d3215a037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327943#discussion_r1817874838
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objects-rotator/package.nix b/pkgs/by-name/ob/objects-rotator/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp objectsRotator $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp objectsRotator $out/bin/
    runHook postInstall
  '';
```
