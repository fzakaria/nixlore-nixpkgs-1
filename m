From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Thu, 06 Jun 2024 16:09:02 +0000
Message-ID: <317279.rc1629816733@nixpkgs.nixlore.dev>
In-Reply-To: <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev> <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279#discussion_r1629816733
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "A theme manager for LeftWM";
> +    homepage = "https://github.com/leftwm/leftwm-theme";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      denperidge
> +    ];
> +  };

```suggestion
  meta = {
    broken = (stdenv.isLinux && stdenv.isAarch64);
    description = "A theme manager for LeftWM";
    homepage = "https://github.com/leftwm/leftwm-theme";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ denperidge ];
  };
```
