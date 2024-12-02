From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Mon, 02 Dec 2024 20:08:37 +0000
Message-ID: <355894.rc1866544379@nixpkgs.nixlore.dev>
In-Reply-To: <355894.patch.3111f846e9d1@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.patch.3111f846e9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1866544379
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "out"
> +    "doc"
> +    "man"
> +    "dev"
> +  ];
> +
> +  enableParallelBuilding = true;
> +

```suggestion

  passthru = {
    tests.version = testers.testVersion {
      package = finalAttrs.finalPackage;
      version = "v${finalAttrs.version}";
    };

    updateScript = nix-update-script { };
  };

```
Not blocking ofc, but adding these would help make maintenance a bit easier ([versionCheckHook](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) is also an alternative)
