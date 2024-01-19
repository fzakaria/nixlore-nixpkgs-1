From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterfox: init at 119.0
Date: Fri, 19 Jan 2024 20:40:20 +0000
Message-ID: <268357.rc1459731471@nixpkgs.nixlore.dev>
In-Reply-To: <268357.patch.f0dbc9f3db0d@nixpkgs.nixlore.dev>
References: <268357@nixpkgs.nixlore.dev> <268357.patch.f0dbc9f3db0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268357#discussion_r1459731471
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/betterfox/default.nix b/pkgs/misc/betterfox/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/betterfox
> +    cp -r * $out/share/betterfox/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/betterfox
    cp -r * $out/share/betterfox/
    runHook postInstall
  '';
```
