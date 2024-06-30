From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undollar: migrate from nodePackages
Date: Sun, 30 Jun 2024 09:35:17 +0000
Message-ID: <323303.rc1660112898@nixpkgs.nixlore.dev>
In-Reply-To: <323303.patch.de35b39f80d6@nixpkgs.nixlore.dev>
References: <323303@nixpkgs.nixlore.dev> <323303.patch.de35b39f80d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323303#discussion_r1660112898
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "eats the dollar sign in the command you just pasted into your terminal";
> +    mainProgram = "$";
> +    homepage = "https://github.com/xtyrrell/undollar";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ pyrox0 ];
> +  };

```suggestion
    maintainers = with lib.maintainers; [ pyrox0 ];
    inherit (nodejs.meta) platforms;
  };
```

Hopefully, this should remove the `10.rebuild-darwin: 0` label.
