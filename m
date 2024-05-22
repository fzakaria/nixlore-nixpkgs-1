From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Wed, 22 May 2024 10:14:18 +0000
Message-ID: <304721.rc1609689394@nixpkgs.nixlore.dev>
In-Reply-To: <304721.rc1608853035@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.rc1608853035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1609689394
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    cp lldap-cli $out/bin
> +    chmod +x $out/bin/lldap-cli
> +
> +    substituteInPlace $out/bin/lldap-cli --replace "curl" "${curl}/bin/curl"
> +    substituteInPlace $out/bin/lldap-cli --replace "jq" "${jq}/bin/jq"
> +    substituteInPlace $out/bin/lldap-cli --replace "column" "${util-linux}/bin/column"
> +    substituteInPlace $out/bin/lldap-cli --replace "lldap_set_password" "${lldap}/bin/lldap_set_password"

Actually, try using something like https://github.com/nix-community/patsh or https://github.com/abathur/resholve. I wouldn't recommend using the latter anymore, though, since it depends on Python 2.7 which has been EOL for like 3-4 years now
