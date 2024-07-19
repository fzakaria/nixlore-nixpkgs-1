From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Fri, 19 Jul 2024 08:39:46 +0000
Message-ID: <327321.rc1684053333@nixpkgs.nixlore.dev>
In-Reply-To: <327321.rc1684006432@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.rc1684006432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1684053333
X-GitHub-Login: zaninime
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

Applied
