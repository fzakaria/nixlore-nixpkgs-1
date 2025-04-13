From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:35:57 +0000
Message-ID: <262427.rc2041104981@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2041104981
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,756 @@
> [...]
> +          {
> +            # Ability to restart server
> +            command = "${pkgs.systemd}/bin/shutdown -r now";
> +            options = [ "NOPASSWD" ];
> +          }
> +        ];
> +      }
> +    ];

This seems like it could potentially be dangerous, but unfortunately I'm not too certain of how this could be sandboxed. Although the impact here is pretty limited so it's probably (?) fine? You probably don't need to change anything.
