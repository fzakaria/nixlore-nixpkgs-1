From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 19 Jul 2024 08:15:47 +0000
Message-ID: <327321.rc1684006432@nixpkgs.nixlore.dev>
In-Reply-To: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1684006432
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -25,109 +101,61 @@ stdenv.mkDerivation rec {
> [...]
>    # Install udev rules, but remove lines that set up the udev-acl
>    # stuff, since that is handled by udev's own rules (70-udev-acl.rules)
>    postInstall = ''
> -    rm -v $out/bin/License.txt
>      mkdir -p $out/etc/udev/rules.d
> -    sed -i '/udev-acl/d' usb/55-Argyll.rules
> -    cp -v usb/55-Argyll.rules $out/etc/udev/rules.d/
> +    install -m 0644 udev-rules/55-Argyll.rules $out/etc/udev/rules.d/

AFAIK adding the `-D` option creates the destination directory as needed, removing the need for `mkdir -p $out/etc/udev/rules.d` in the line above.
```suggestion
    install -Dm 0644 udev-rules/55-Argyll.rules $out/etc/udev/rules.d/
```

❓ Out of curiosity: Are udev-rules Linux specific? If yes installation could be omitted on darwin.
