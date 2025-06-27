From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] euphonica: init at 0.94.1-alpha
Date: Fri, 27 Jun 2025 04:25:05 +0000
Message-ID: <420363.rc2170743986@nixpkgs.nixlore.dev>
In-Reply-To: <420363.patch.2aaf840753f4@nixpkgs.nixlore.dev>
References: <420363@nixpkgs.nixlore.dev> <420363.patch.2aaf840753f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420363#discussion_r2170743986
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euphonica/package.nix b/pkgs/by-name/eu/euphonica/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-HfWjNoyAUd2fVRnc5Ii7suyTel7tPKjPs5bUmQCY6R4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;
> +    name = "${finalAttrs.pname}-${finalAttrs.version}";

```suggestion
    inherit (finalAttrs) pname version src;
```
