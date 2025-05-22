From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: init at 1.0.6
Date: Thu, 22 May 2025 11:18:39 +0000
Message-ID: <409649.rc2102308053@nixpkgs.nixlore.dev>
In-Reply-To: <409649.patch.401acacb1bb8@nixpkgs.nixlore.dev>
References: <409649@nixpkgs.nixlore.dev> <409649.patch.401acacb1bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409649#discussion_r2102308053
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/distroshelf/package.nix b/pkgs/by-name/di/distroshelf/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "ranfdev";
> +    repo = "DistroShelf";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g+NHzz91DcdQE6KVr80ypt+IBz6w3Md27tocnKsm9b0=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;

```suggestion
    inherit (finalAttrs) pname version src;
```

To better catch hash mismatch in updates
