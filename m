From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Mon, 04 Aug 2025 12:05:12 +0000
Message-ID: <422076.rc2251277305@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2251277305
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -210,7 +185,8 @@ let
>          StateDirectory = [ "acme/.minica" ];
>          BindPaths = "/var/lib/acme/.minica:/tmp/ca";
>        };
> -    })
> +    }

Since this is no longer optional, you can drop the lib.mkMerge on L139 and combine the selfsigned stuff with the core setup service.
