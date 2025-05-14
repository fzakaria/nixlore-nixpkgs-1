From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 14 May 2025 08:06:39 +0000
Message-ID: <406725.rc2088332948@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2088288895@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2088288895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2088332948
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,66 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      # nordvpnd relies on hardcorded path to the following
> +      "L /usr/lib/nordvpn - - - - ${nordvpnPkg}/lib/nordvpn"
> +      # this fold will contain the socket used between nordvpnd and nordvpn
> +      "D /run/nordvpn 0770 root nordvpn"
> +    ];
> +
> +    users.groups.nordvpn = { };

To enable a user process running `nordvpn` to communicate with `nordvpnd` over `/run/nordvpn/nordvpnd.sock`, the socket's permissions and ownership must allow reading and writing. This is achieved by setting the socket's permissions to `770` and its group to **nordvpn**. Additionally, the host's configuration must include the **nordvpn** group in the user's groups, allowing communication with the `nordvpnd` daemon without requiring root privileges.
