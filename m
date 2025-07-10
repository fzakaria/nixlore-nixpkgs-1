From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 14:07:51 +0000
Message-ID: <402019.rc2197849039@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197849039
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +      repo = "xtensor";
> +      rev = "825c0fd8a465049c06ad89fa3911b342dbffcabf";
> +      hash = "sha256-gg1R/4ykdOQOpNzKUViaCdybvIXosJobduIagRv/15E=";
> +    };
> +
> +    preConfigure = ''
> +      echo "Fixing xtensor.pc.in for Nix compatibility..."
> +      find . -name xtensor.pc.in -exec sed -i 's|${prefixVar}/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_FULL_LIBDIR@|g' {} \;

`prefixVar` is only ever used here. Consider:

```suggestion
      find . -name xtensor.pc.in -exec sed -i 's|''${prefix}/@CMAKE_INSTALL_LIBDIR@|@CMAKE_INSTALL_FULL_LIBDIR@|g' {} \;
```

and dropping the variable
