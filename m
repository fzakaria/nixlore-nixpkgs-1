From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Mon, 12 Aug 2024 20:16:50 +0000
Message-ID: <332183.rc1714319524@nixpkgs.nixlore.dev>
In-Reply-To: <332183.rc1712955306@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.rc1712955306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1714319524
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -119,6 +120,11 @@ let
>      ${builtins.concatStringsSep "\n" (map linkManifestEntry enabledManifests)}
>      ${builtins.concatStringsSep "\n" (lib.mapAttrsToList linkChartEntry cfg.charts)}
>      ${builtins.concatStringsSep "\n" (map linkImageEntry cfg.images)}
> +
> +    ${lib.optionalString ((cfg.containerdConfigTemplate or null) != null) ''

Right, I wasn't sure if it was possible for `cfg.containerdConfigTemplate` to be undefined so thought it best to be defensive. Could probably change it to `lib.optionalString (cfg.containerdConfigTemplate != null)` ?
