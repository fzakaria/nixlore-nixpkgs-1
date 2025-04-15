From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 12:51:37 +0000
Message-ID: <398587.rc2044457097@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2044370930@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2044370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044457097
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -0,0 +1,261 @@
> [...]
> +    nonEmptyStr
> +    nullOr
> +    strMatching
> +    submodule
> +    ;
> +in
> +{
> +  options.services.firewalld.zones = mkOption {

It needs to be converted to XML, so we would not want to have extra unknown fields.  But we might need to allow for "rich language" rules which aren't currently configurable from Nix.
