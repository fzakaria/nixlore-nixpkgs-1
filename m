From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshrss-extensions: init
Date: Mon, 10 Jun 2024 11:11:24 +0000
Message-ID: <307459.rc1633070015@nixpkgs.nixlore.dev>
In-Reply-To: <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
References: <307459@nixpkgs.nixlore.dev> <307459.patch.bf3e0af6baff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307459#discussion_r1633070015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/freshrss/extensions/freshrss-utils.nix b/pkgs/servers/web-apps/freshrss/extensions/freshrss-utils.nix
> @@ -0,0 +1,47 @@
> [...]
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p "$out/$installPrefix"
> +        find . -mindepth 1 -maxdepth 1 | xargs -d'\n' mv -t "$out/$installPrefix/"
> +
> +        runHook postInstall
> +      '';

```suggestion
      '';

      passthru = passthru // {
        inherit FreshRssExtUniqueId;
      };
```
