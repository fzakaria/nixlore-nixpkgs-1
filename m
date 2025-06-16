From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Mon, 16 Jun 2025 05:15:10 +0000
Message-ID: <417133.rc2149060004@nixpkgs.nixlore.dev>
In-Reply-To: <417133.patch.aa8481ac52cf@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.patch.aa8481ac52cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2149060004
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    clamav
> +    librsvg
> +    (python3.withPackages (
> +      ps: with ps; [
> +        pygobject3
> +        pycairo
> +      ]
> +    ))

Since you're using this Python env multiple times, it's safer to abstract it in a `let..in` block and just use that var instead
```suggestion
    pythonEnv
```
