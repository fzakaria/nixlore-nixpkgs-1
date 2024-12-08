From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Sun, 08 Dec 2024 16:48:15 +0000
Message-ID: <360140.rc1874951479@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1873486906@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1873486906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1874951479
X-GitHub-Login: markuskowa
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

I mean: add a note to the text in the enable option, warning that the cgi server should be protected from unauthorized access.
