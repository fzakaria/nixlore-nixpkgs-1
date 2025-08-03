From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactive-resume: init at 4.4.4
Date: Sun, 03 Aug 2025 23:37:49 +0000
Message-ID: <421196.rc2250184763@nixpkgs.nixlore.dev>
In-Reply-To: <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
References: <421196@nixpkgs.nixlore.dev> <421196.patch.767c2fbf4b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421196#discussion_r2250184763
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reactive-resume/package.nix b/pkgs/by-name/re/reactive-resume/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    repo = "Reactive-Resume";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-A+pa+9kj0G/RpvKoiwS3X8NPDNzvsfAaWMrZEy7RZ40=";
> +  };
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-l5cUyAH/Fg/8T3JrneoIrfqkMWBrhIuf1PCIBkb9X4A=";

Please rebase to master and set this, otherwise the package would fail to build upon merging.

```suggestion
    fetcherVersion = 1;
    hash = "sha256-l5cUyAH/Fg/8T3JrneoIrfqkMWBrhIuf1PCIBkb9X4A=";
```
