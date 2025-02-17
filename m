From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:54:58 +0000
Message-ID: <374647.rc1958837294@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958837294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      repo = "firezone";
> +      rev = "7ea17c144a98780600cd8c40c4d5b6b344f9d917";
> +      hash = "sha256-GNwmrFm+sc7IDIyKvCm0OOyiY99wbBzUEBECLamW1Qs=";
> +
> +      # This is necessary to allow sending mails via SMTP, as the default
> +      # SMTP adapter is current broken: https://github.com/swoosh/swoosh/issues/785
> +      postFetch = ''
> +        ${lib.getExe git} -C $out apply ${./0000-add-mua.patch}

```suggestion
        ${lib.getExe gitMinimal} -C $out apply ${./0000-add-mua.patch}
```
