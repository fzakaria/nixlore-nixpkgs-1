From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:43:20 +0000
Message-ID: <374132.rc1917310060@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.d6b66eabf930@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.d6b66eabf930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917310060
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencloud/package.nix b/pkgs/by-name/ve/vencloud/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Cloud settings sync for vencord";
> +    homepage = "https://github.com/Vencord/Vencloud";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ eveeifyeve ];
> +  };

```suggestion
  meta = {
    description = "Vencord's API for cloud settings sync";
    homepage = "https://github.com/Vencord/Vencloud";
    changelog = "https://github.com/Vencord/Vencloud/releases/tag/${src.tag}";
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ eveeifyeve ];
    mainProgram = "backend";
  };
```
Nitpicking on the `with lib`;, but `mainProgram` and `changelog` would be nice here. We can also use the same description from upstream README
