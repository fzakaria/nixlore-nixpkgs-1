From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: add extraJsonFile option
Date: Tue, 11 Feb 2025 18:28:18 +0000
Message-ID: <376490.rc1951369804@nixpkgs.nixlore.dev>
In-Reply-To: <376490.rc1941747580@nixpkgs.nixlore.dev>
References: <376490@nixpkgs.nixlore.dev> <376490.rc1941747580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376490#discussion_r1951369804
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
> +      "<(${lib.getExe pkgs.jq} -s '.[0] * .[1]' ${provisionStateJson} ${cfg.provision.extraJsonFile})"

Yes, kanidm-provision doesn't need nested types in lists. As long as lists of strings can be merged it will work. I also don't anticipate ever having to use such types since from a Nix-centric perspective we can usually express that better as an attribute set anyway.

Personally I think this change is fine, maybe just add a short comment about the theoretical issue.
