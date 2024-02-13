From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 08:33:55 +0000
Message-ID: <287236.rc1487401030@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486880978@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486880978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487401030
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,418 @@
> [...]
> +            });
> +            Type = "oneshot";
> +            User = "root";
> +            RemainAfterExit = "yes";
> +            Restart = "no";
> +          };
> +        }
> +      );

actually seems like it does the right thing as long as the `Directory` itself is owned by the "wrong" user https://github.com/systemd/systemd/issues/11842
it won't descend into it otherwise
