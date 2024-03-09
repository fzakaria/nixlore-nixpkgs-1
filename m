From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: extend k3s module
Date: Sat, 09 Mar 2024 08:48:13 +0000
Message-ID: <275180.rc1518537723@nixpkgs.nixlore.dev>
In-Reply-To: <275180.rc1514036173@nixpkgs.nixlore.dev>
References: <275180@nixpkgs.nixlore.dev> <275180.rc1514036173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275180#discussion_r1518537723
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -114,6 +207,128 @@ in
> [...]
> +              ];
> +            };
> +          }
> +        ];
> +      '';
> +      description = lib.mdDoc ''
> +        Auto-deploying manifests that are linked to {file}`${manifestDir}` before k3s starts.
> +        This option only makes sense on server nodes (`role = server`).

Similar to the charts, I added a warning for non server nodes since this won't break anything.
