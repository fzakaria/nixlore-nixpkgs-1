From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kazv: 0.5.0 -> 0.6.0 (and dependencies)
Date: Tue, 08 Jul 2025 12:13:38 +0000
Message-ID: <422739.rc2192345003@nixpkgs.nixlore.dev>
In-Reply-To: <422739.patch.d48d23b27b5f@nixpkgs.nixlore.dev>
References: <422739@nixpkgs.nixlore.dev> <422739.patch.d48d23b27b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422739#discussion_r2192345003
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix b/pkgs/by-name/vo/vodozemac-bindings-cpp/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "kazv";
> +    repo = "vodozemac-bindings";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DOc5GxMgpecJeQtkDSwvGD+bOyCZ8XRQ/uC/RAnKQv4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;

```suggestion
    inherit (finalAttrs) pname version src;
```

Forcing people to not forget about updating hash. Hash will change after this
