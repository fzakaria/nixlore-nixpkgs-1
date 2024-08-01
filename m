From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Thu, 01 Aug 2024 12:45:54 +0000
Message-ID: <325541.rc1700078943@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1698859030@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1698859030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1700078943
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,421 @@
> [...]
> +    ''
> +    + cfg.extraConfig;
> +  settings_py = pkgs.runCommand "weblate_settings.py" { } ''
> +    mkdir -p $out
> +    cat ${finalPackage}/${python.sitePackages}/weblate/settings_example.py > $out/settings.py
> +    cat >> $out/settings.py <<EOF
> +    ${weblateConfig}EOF
> +  '';

Love it, I always prefer nixpkgs features over bash features.
