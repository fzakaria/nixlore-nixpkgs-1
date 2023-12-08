From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Fri, 08 Dec 2023 01:39:49 +0000
Message-ID: <272774.rc1419842595@nixpkgs.nixlore.dev>
In-Reply-To: <272774.rc1419817215@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev> <272774.rc1419817215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#discussion_r1419842595
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -2,20 +2,25 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  src =
> +    if builtins.elem stdenv.hostPlatform.system lib.platforms.linux
> +    then passthru.sources.linux
> +    else passthru.sources.darwin;

Thanks. I made and pushed your changes as well as a corresponding change `update.sh` to match. I tested both the update script and building again.

Let me know if you see any other changes.
