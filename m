From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Sun, 10 Nov 2024 14:13:19 +0000
Message-ID: <353616.rc1835705646@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1835688222@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1835688222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1835705646
X-GitHub-Login: pluiedev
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

I think I would prefer something like `lib.types.notStorePath` or something but that's not an essential improvement IMO
