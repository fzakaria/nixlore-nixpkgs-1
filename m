From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 17:14:39 +0000
Message-ID: <353651.rc1850708250@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828347906@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828347906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850708250
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged"
> +        ];
> +        StateDirectory = "conduwuit";

I would prefer not to set `RuntimeDirectoryMode=0750` by default since this would require users to either override this option or to statically allocate the `conduwuit` user/group if they wish to put the unix socket in `RuntimeDirectory`.

Users can easily set `RuntimeDirectoryMode=` independent of this module if they wish to further restrict access to the unix sockt.
