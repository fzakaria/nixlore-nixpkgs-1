From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fontforge: fix error: Core python package 'pkg_resources' not found: Cannot discover plugins
Date: Wed, 18 Dec 2024 17:24:08 +0000
Message-ID: <355789.rc1890597107@nixpkgs.nixlore.dev>
In-Reply-To: <355789.rc1890543274@nixpkgs.nixlore.dev>
References: <355789@nixpkgs.nixlore.dev> <355789.rc1890543274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355789#discussion_r1890597107
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
> @@ -67,16 +116,20 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall =
> -    # get rid of the runtime dependency on python
> -    lib.optionalString (!withPython) ''
> -      rm -r "$out/share/fontforge/python"
> -    '';
> +    ''
> +      wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
> +    ''

I would like to first know what `$out/share/fontforge/python` does. Do you know that?
