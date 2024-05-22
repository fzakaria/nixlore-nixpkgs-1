From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Wed, 22 May 2024 05:10:17 +0000
Message-ID: <304721.rc1609267579@nixpkgs.nixlore.dev>
In-Reply-To: <304721.rc1608853035@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.rc1608853035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1609267579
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

The thing is that it's still pretty much doing the same thing and it's not exactly extensible. ~~That said, I just realized that you could just add these to the nativeBuildInputs and the script should be able to use them just fine~~

Actually, scratch that — this is a user-facing script so that wouldn't work
