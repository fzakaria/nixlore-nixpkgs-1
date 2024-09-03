From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-fluent: init at 0.4.0-unstable-2024-03-30
Date: Tue, 03 Sep 2024 20:48:12 +0000
Message-ID: <306534.rc1742673552@nixpkgs.nixlore.dev>
In-Reply-To: <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
References: <306534@nixpkgs.nixlore.dev> <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306534#discussion_r1742673552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +        for asset in arrow.png next.png back.png radio.png ; do
> +            if [[ $(identical $variant/$asset $out/common/$asset) -eq 0 ]]; then
> +                ln -s $out/common/$asset $out/share/fcitx5/themes/$variant/$asset
> +            else
> +                cp -r $variant/$asset $out/share/fcitx5/themes/$variant/$asset
> +            fi
> +        done
> +    done

We use 2 spaces to intend in nix files even for shell code
