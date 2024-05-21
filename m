From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Tue, 21 May 2024 19:25:42 +0000
Message-ID: <304721.rc1608853035@nixpkgs.nixlore.dev>
In-Reply-To: <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1608853035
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

There's probably a more elegant way of doing this. Maybe try replacing the shebang with a nix-shell with these dependencies?
