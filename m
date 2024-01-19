From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 09:43:18 +0000
Message-ID: <281814.rc1458674424@nixpkgs.nixlore.dev>
In-Reply-To: <281814.rc1458638732@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.rc1458638732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458674424
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsync/package.nix b/pkgs/by-name/bs/bsync/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 bsync -t $out/bin
> +    runHook postInstall
> +  '';
> +

Yes, I think you should be able open a pure nix-shell with the package like this:

```
nix-shell --pure -A bsync
```
