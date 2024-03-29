From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Fri, 29 Mar 2024 17:43:39 +0000
Message-ID: <299797.rc1544727005@nixpkgs.nixlore.dev>
In-Reply-To: <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev> <299797.patch.4f6dbf269650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#discussion_r1544727005
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstep/package.nix b/pkgs/by-name/ds/dstep/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = sources.${stdenv.hostPlatform.system} or (throw
> +    "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 dstep $out/bin

Current code will copy the dstep binary to $out with the name bin rather than $out/bin
```suggestion
    install -Dm755 dstep $out/bin/dstep
```
