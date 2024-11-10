From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Sun, 10 Nov 2024 12:54:16 +0000
Message-ID: <353616.rc1835688222@nixpkgs.nixlore.dev>
In-Reply-To: <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1835688222
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fusion.nix b/nixos/modules/services/web-apps/fusion.nix
> @@ -0,0 +1,144 @@
> [...]
> +    passwordFile = lib.mkOption {
> +      type = lib.types.path;
> +      example = "/run/keys/fusion-password";
> +      description = ''
> +        A file containing the password for the Fusion web interface.
> +
> +        This should be a path pointing to a file within a secure directory and NEVER
> +        in the Nix store (which is world-readable)!

might it make sense to add a check to protect users from themselves on this [like here](https://github.com/NixOS/nixpkgs/pull/326306/files#diff-1eb0d5f14641b3640a20d71e7d4e1a9b9efcca7b152f5115f4029651bcff5817R193-R197)?
(maybe similar considerations could hold for other path options here.)
