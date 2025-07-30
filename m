From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: init at 0.4.0-beta-release
Date: Wed, 30 Jul 2025 13:19:46 +0000
Message-ID: <419484.rc2242674598@nixpkgs.nixlore.dev>
In-Reply-To: <419484.patch.8d0984def2c9@nixpkgs.nixlore.dev>
References: <419484@nixpkgs.nixlore.dev> <419484.patch.8d0984def2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419484#discussion_r2242674598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +    npmBuildScript = "generate";
> +
> +    postInstall = ''
> +      for i in static_pages static_pages.go; do
> +        cp -r application/controller/$i \
> +          $out/lib/node_modules/sshwifty-ui/application/controller
> +      done

```suggestion
      cp -r application/controller/{static_pages,static_pages.go} \
        $out/lib/node_modules/sshwifty-ui/application/controller
```
we could simplify this a bit but on you
