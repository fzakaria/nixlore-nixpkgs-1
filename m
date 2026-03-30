From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Mon, 30 Mar 2026 10:36:13 +0000
Message-ID: <379544.rc3008954243@nixpkgs.nixlore.dev>
In-Reply-To: <379544.patch.d351564da017@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev> <379544.patch.d351564da017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#discussion_r3008954243
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/fex.nix b/nixos/modules/virtualisation/fex.nix
> @@ -0,0 +1,337 @@
> [...]
> +    nix.settings = lib.mkIf cfg.addToNixSandbox {
> +      extra-platforms = [ "x86_64-linux" "i386-linux" ];
> +      extra-sandbox-paths = [ "/run/binfmt" "${cfg.package}" ];
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ andre4ik3 ];
> +}

nit: consider adding `meta.doc` pointing to a documentation file, not required but nice to have for discoverability
