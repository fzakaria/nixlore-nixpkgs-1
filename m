From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Mon, 11 Mar 2024 19:27:44 +0000
Message-ID: <291442.rc1520316027@nixpkgs.nixlore.dev>
In-Reply-To: <291442.patch.34a207ec0005@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.patch.34a207ec0005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1520316027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-serRHyxYp+HV1h/MtEn8LOD8DkmfOb3vR5Mcypaq6RM=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace IMSProg_programmer/CMakeLists.txt \
> +      --replace-fail "set(UDEVDIR \"/usr/lib/udev\")" "" \
> +      --replace "''${UDEVDIR}/rules.d" "$out/lib/udev/rules.d"

```suggestion
      --replace-fail "''${UDEVDIR}/rules.d" "$out/lib/udev/rules.d"
```
etc
