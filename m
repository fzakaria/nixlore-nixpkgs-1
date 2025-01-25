From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Sat, 25 Jan 2025 12:26:54 +0000
Message-ID: <376490.rc1929534377@nixpkgs.nixlore.dev>
In-Reply-To: <376490.patch.16cdde80082e@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.patch.16cdde80082e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1929534377
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -182,6 +182,12 @@ let
>          fi
>        '';
> 
> +  finalJson =
> +    if cfg.provision.extraJsonFile != null then
> +      "<(echo \"$(${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${cfg.provision.extraJsonFile} ${provisionStateJson})\")"

The `echo` in `<(echo "$(jq)")` is a noop, just `<(jq ...)` should do the same thing
