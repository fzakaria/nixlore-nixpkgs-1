From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Fri, 29 Dec 2023 18:09:06 +0000
Message-ID: <276997.rc1438360007@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438360007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,share}
> +    chmod +x bin/maltego
> +    cp -aR . "$out/share/${pname}/"
> +    makeWrapper $out/share/${pname}/bin/${pname} $out/bin/${pname} \

```suggestion
    cp -aR . "$out/share/maltego/"
    makeWrapper $out/share/maltego/bin/maltego $out/bin/maltego \
```
