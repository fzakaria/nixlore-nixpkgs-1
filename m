From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 16:25:04 +0000
Message-ID: <364692.rc1884180261@nixpkgs.nixlore.dev>
In-Reply-To: <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884180261
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    # To work around this, we manually set the the name
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => '${fqpn}';" $out/bin/${fqpn}
> +  '';
> +
> +  meta = {
> +    description = "Desktop application to configure Touchégg";
> +    homepage = "https://github.com/JoseExposito/touche";
> +    license = with lib.licenses; [ gpl3Plus ];

```suggestion
    license = [ lib.licenses.gpl3Plus ];
```
Nitpick, no need to use `with` here.
