From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Sun, 13 Jul 2025 18:53:18 +0000
Message-ID: <421196.rc2203493078@nixpkgs.nixlore.dev>
In-Reply-To: <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev> <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196#discussion_r2203493078
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-l5cUyAH/Fg/8T3JrneoIrfqkMWBrhIuf1PCIBkb9X4A=";
> +  };
> +
> +  buildInputs = [ openssl.dev ];

```suggestion
  buildInputs = [ openssl ];
```
stdenv already resolves dev outputs
