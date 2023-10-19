From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 19:06:49 +0000
Message-ID: <261867.rc1365994611@nixpkgs.nixlore.dev>
In-Reply-To: <261867.rc1365975736@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev> <261867.rc1365975736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#discussion_r1365994611
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -349,7 +364,6 @@ in
>          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
>        };
>        environment = env // {
> -        PATH = mkForce pkg.path;

Overriding PATH there made it so that `head`, `tr` and `cat` were not in the path. Instead of prefixing all of those with pkgs.coreutils I tried if I could just remove this line and it seems to work.
