From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 17 Jun 2025 08:55:41 +0000
Message-ID: <406725.rc2151715726@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2139114410@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2139114410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2151715726
X-GitHub-Login: different-error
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

Thanks for the patch. I'm surprised that `chmod +w` doesn't work but `chmod -R +w` works. I've updated the **package.nix** to apply the patch. Since I cannot reproduce the issue on my end, could you try the latest changes and verify that it works as expected?
