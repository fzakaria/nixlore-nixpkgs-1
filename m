From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduvpn-client: init at 4.2.0
Date: Sat, 06 Jan 2024 10:23:05 +0000
Message-ID: <278995.rc1443685638@nixpkgs.nixlore.dev>
In-Reply-To: <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
References: <278995@nixpkgs.nixlore.dev> <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278995#discussion_r1443685638
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PYTHONPATH : "$out/${python3Packages.python.sitePackages}"
> +    )
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace $out/${python3Packages.python.sitePackages}/eduvpn/utils.py --replace '/usr/local' "$out"

can you patch it instead? The default code is there so that it loops through the common paths, but in packaging I would want a hardcoded patch with only one option. Now it only replaces the /usr/local option
