From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 16 May 2025 08:11:52 +0000
Message-ID: <406725.rc2092560861@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2092560861
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    BIN_PATH=$out/bin
> +    mkdir -p $BIN_PATH
> +    mv bin/norduserd $BIN_PATH
> +    ln -s ${patchedPkgs.openvpn}/bin/openvpn $BIN_PATH
> +    ln -s ${wireguard-tools}/bin/wg $BIN_PATH

This leads to leaking the patched openvpn and wireguard-tools into the bin directory for the end user.
Can we patch nordvpn to give them a full path to the binary directly?
