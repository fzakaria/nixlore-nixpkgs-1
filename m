From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Wed, 31 Jul 2024 17:22:56 +0000
Message-ID: <325541.rc1698859030@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1698859030
X-GitHub-Login: Radvendii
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

Eh. In some ways this is nicer, but it uses less well-known nixpkgs features. I'm not attached to this suggestion but thought it was worth noting that it's available in case you like it.
```suggestion
  settings_py = pkgs.runCommand "weblate_settings.py" {
    inherit weblateConfig;
    passAsFile = [ "weblateConfig" ];
  } ''
    mkdir -p $out
    cat \
      ${finalPackage}/${python.sitePackages}/weblate/settings_example.py \
      $weblateConfigPath \
      > $out/settings.py
  '';
```
