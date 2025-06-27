From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-signoff: init at 0.2.1
Date: Fri, 27 Jun 2025 07:45:03 +0000
Message-ID: <420446.rc2171073647@nixpkgs.nixlore.dev>
In-Reply-To: <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
References: <420446@nixpkgs.nixlore.dev> <420446.patch.0619df716ed7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420446#discussion_r2171073647
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-signoff/package.nix b/pkgs/by-name/gh/gh-signoff/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    install -D -m755 "gh-signoff" "$out/bin/gh-signoff"
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D -m755 "gh-signoff" "$out/bin/gh-signoff"
    runHook postInstall
  '';
```
