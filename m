From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Sun, 09 Mar 2025 22:56:58 +0000
Message-ID: <387888.rc1986441781@nixpkgs.nixlore.dev>
In-Reply-To: <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.patch.cc4e46284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r1986441781
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    changelog = "https://github.com/BitBoxSwiss/bitbox-bridge/blob/master/CHANGELOG.md#${
> +      builtins.replaceStrings [ "." ] [ "" ] version
> +    }";
> +    license = lib.licenses.asl20;
> +    maintainers = [
> +      lib.maintainers.izelnakri
> +      lib.maintainers.tensor5
> +    ];

You can simplify this:

```suggestion
    maintainers = with lib.maintainers; [
      izelnakri
      tensor5
    ];
```
