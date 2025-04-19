From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Sat, 19 Apr 2025 17:33:15 +0000
Message-ID: <318630.rc2051538450@nixpkgs.nixlore.dev>
In-Reply-To: <318630.patch.e4fb0507b8c8@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev> <318630.patch.e4fb0507b8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#discussion_r2051538450
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -382,7 +399,6 @@ let
>          );
>          NOTIFYCMD = lib.mkDefault "${pkgs.nut}/bin/upssched";
>          POWERDOWNFLAG = lib.mkDefault "/run/killpower";
> -        RUN_AS_USER = "root"; # TODO: replace 'root' by another username.

In the previous hunk, RUN_AS_USER is set to nutmon. Why isn't this set here too? Feels like doc and impl. disagrees.
