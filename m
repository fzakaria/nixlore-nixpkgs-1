From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ykush: init at 1.3.0
Date: Mon, 20 May 2024 03:17:06 +0000
Message-ID: <305150.rc1606198748@nixpkgs.nixlore.dev>
In-Reply-To: <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev> <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150#discussion_r1606198748
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    longDescription = ''
> +      contols the features of YepKit USB hubs, allowing one to arbitrarily
> +      turn ports on and off and otherwise control the hub.
> +    '';
> +    homepage = "https://github.com/Yepkit/ykush";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ ktemkin ];
> +    mainProgram = "ykushcmd";

```suggestion
    mainProgram = "ykushcmd";
    platforms = lib.platforms.linux;
```

Remember `stdenv` doesn't set `platforms` automatically.
