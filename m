From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Mon, 27 May 2024 02:33:35 +0000
Message-ID: <314888.rc1615410559@nixpkgs.nixlore.dev>
In-Reply-To: <314888.patch.e97220ecf1e8@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev> <314888.patch.e97220ecf1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#discussion_r1615410559
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nixos-jobserver.nix b/nixos/modules/services/misc/nixos-jobserver.nix
> @@ -0,0 +1,78 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    nix.sandboxPaths = [ "/build-support/jobserver=${tokenFile}?" ];
> +
> +    systemd.services.nixos-jobserver = {

running this as root is most unwise in practice but running it as another user seems to be nearly impossible. when fuse doesn't fuck us over systemd does.
