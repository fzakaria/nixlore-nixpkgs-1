From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjph: init at 0.14.2
Date: Sat, 06 Jul 2024 23:45:30 +0000
Message-ID: <324125.rc1667494838@nixpkgs.nixlore.dev>
In-Reply-To: <324125.patch.fedc0b231a6b@nixpkgs.nixlore.dev>
References: <324125@nixpkgs.nixlore.dev> <324125.patch.fedc0b231a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324125#discussion_r1667494838
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjph/package.nix b/pkgs/by-name/op/openjph/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Open-source implementation of JPEG2000 Part-15 (or JPH or HTJ2K)";
> +    homepage = "https://openjph.org/";
> +    maintainers = with lib.maintainers; [ abustany ];
> +    license = lib.licenses.bsd2;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    pkgConfigModules = [ "openjph" ];
```
this is required for the pkg-config test introduced above
