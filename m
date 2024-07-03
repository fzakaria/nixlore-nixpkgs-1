From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaphor: 2.8.2 -> 2.25.1; better-exceptions: init at 0.3.3
Date: Wed, 03 Jul 2024 20:43:55 +0000
Message-ID: <322887.rc1664769505@nixpkgs.nixlore.dev>
In-Reply-To: <322887.patch.b290ac35f46e@nixpkgs.nixlore.dev>
References: <322887@nixpkgs.nixlore.dev> <322887.patch.b290ac35f46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322887#discussion_r1664769505
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Pretty and helpful exceptions, automatically";
> +    homepage = "https://github.com/qix-/better-exceptions";
> +    license = licenses.mit;
> +    maintainers = [ ];
> +  };

Currently, use with lib in meta is not recommanded anymore.
Consider to add yourself as package maintainers.
I not sure if package from pypi should add [binaryNativeCode](https://nixos.org/manual/nixpkgs/unstable/#lib.sourceTypes.binaryNativeCode). You may consider if it should be.

```suggestion
  meta = {
    description = "Pretty and helpful exceptions, automatically";
    homepage = "https://github.com/qix-/better-exceptions";
    license = lib.licenses.mit;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ ];
  };
```
