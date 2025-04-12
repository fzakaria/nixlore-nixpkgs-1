From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruri: init at 3.8
Date: Sat, 12 Apr 2025 12:02:11 +0000
Message-ID: <398079.rc2040643144@nixpkgs.nixlore.dev>
In-Reply-To: <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
References: <398079@nixpkgs.nixlore.dev> <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398079#discussion_r2040643144
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    libcap
> +    libseccomp
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 ruri $out/bin/ruri
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 ruri $out/bin/ruri
    runHook postInstall
  '';
```
