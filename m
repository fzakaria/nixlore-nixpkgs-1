From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 22:40:39 +0000
Message-ID: <299797.rc1543803427@nixpkgs.nixlore.dev>
In-Reply-To: <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1543803427
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  name = "dstep";
> +
> +  src = sources.${stdenv.hostPlatform.system} or (throw
> +    "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  installPhase = ''
> +    install -Dm755 dstep $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 dstep $out/bin
    
    runHook postInstall
  '';
```
