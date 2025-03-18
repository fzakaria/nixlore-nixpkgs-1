From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Tue, 18 Mar 2025 17:04:51 +0000
Message-ID: <389071.rc2001535155@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.d130adb903d1@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.d130adb903d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2001535155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  passthru = {
> +    phpPackage = php;
> +    tests = nixosTests.bookstack;
> +  };
> +
> +  postInstall = ''
> +    chmod -R u+w $out/share
> +    mv $out/share/php/${finalAttrs.pname}/* $out

```suggestion
    mv $out/share/php/bookstack/* $out
```
