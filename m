From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Fri, 06 Dec 2024 15:09:23 +0000
Message-ID: <360140.rc1873486906@nixpkgs.nixlore.dev>
In-Reply-To: <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1873486906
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

```suggestion
        enable = lib.mkEnableOption "MooseFS CGI server for web interface";
```

There should also be a warning here: anyone with access to the CGI interface can not only see all the statistics, but also put chunk servers into maintainance mode (i.e. take them out-of-service). One should not turn on the CGI interface without further measures to protect it from unauthorized access.
