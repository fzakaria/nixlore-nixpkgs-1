From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 16:26:25 +0000
Message-ID: <364692.rc1884182013@nixpkgs.nixlore.dev>
In-Reply-To: <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884182013
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  preFixup = ''
> +    # gjs uses the invocation name to add gresource files
> +    # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L159
> +    # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L37
> +    # To work around this, we manually set the the name
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => '${fqpn}';" $out/bin/${fqpn}
> +  '';

```suggestion
  # gjs uses the invocation name to add gresource files
  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L159
  # - https://gitlab.gnome.org/GNOME/gjs/-/blob/6aca7b50785fa1638f144b17060870d721e3f65a/modules/script/package.js#L37
  # To work around this, we manually set the name
  preFixup = ''
    sed -i "1 a imports.package._findEffectiveEntryPointName = () => '${fqpn}';" $out/bin/${fqpn}
  '';
```
IMO this comment shouldn't be inside the string.
