From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Fri, 06 Dec 2024 19:21:25 +0000
Message-ID: <360140.rc1873872904@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1873486906@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1873486906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1873872904
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -168,29 +144,61 @@ in {
> [...]
>              };
>            };
> +          description = "Chunkserver configuration options (mfschunkserver.cfg).";
> +        };
> +      };
> +
> +      cgiserver = {
> +        enable = lib.mkEnableOption ("MooseFS CGI server for web interface");

Yes but the master is itself a critical server I don't see why this is more dangerous.
The CGI is available if you don't want it by default.
