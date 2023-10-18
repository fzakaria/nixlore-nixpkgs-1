From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:29:46 +0000
Message-ID: <261745.rc1362983199@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1362969975@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1362969975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362983199
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,72 @@
> [...]
> +      default = false;
> +      description = lib.mdDoc ''
> +        Open ports in the firewall for TorrentStream daemon.
> +      '';
> +    };
> +    address = lib.mkOption {
> +      type = lib.types.str;
> +      default = "127.0.0.1";

No, localhost is hardcoded in the source code. I'm adding the ability to specify an ip address in the first patch (I'll contact the author later to see if this will be done upstream), because I find it useful.
But I agree, it makes sense to specify 0.0.0.0.0 as the default, considering that the default `openFirewall` setting is false.
