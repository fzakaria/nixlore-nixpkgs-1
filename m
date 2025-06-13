From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 13 Jun 2025 19:55:39 +0000
Message-ID: <406725.rc2145997159@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2139114410@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2139114410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2145997159
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    # use path <<openvpnPatch>>/bin/openvpn instead of /usr/lib/nordvpn/openvpn
> +    old_ovpn_path='filepath.Join(internal.AppDataPathStatic, "openvpn")'
> +    new_ovpn_path=\"${patchedPkgs.openvpn}/bin/openvpn\"
> +    sed -i "s|$old_ovpn_path|$new_ovpn_path|" daemon/vpn/openvpn/config.go
> +
> +    # fix missing include in a broken module preventing cgo compilation
> +    chmod +w vendor/github.com/jbowtie/gokogiri/xpath/

I think something like this using `modPostBuild` to patch the vendor folder would be more pure:

- d1d2b928be76a0cdfb96ef0cfa22ded1f6eaf94d
