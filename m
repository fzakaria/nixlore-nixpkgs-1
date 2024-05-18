From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Sat, 18 May 2024 20:36:37 +0000
Message-ID: <312472.rc1605893751@nixpkgs.nixlore.dev>
In-Reply-To: <312472.patch.c4fd7cf16d53@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.patch.c4fd7cf16d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1605893751
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1627,34 +1627,21 @@ let
> [...]
> -        type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionWireGuardPeer;
> -        description = ''
> -          Each attribute in this set specifies an option in the
> -          `[WireGuardPeer]` section of the unit.  See
> -          {manpage}`systemd.netdev(5)` for details.
> -        '';
> -      };
> +  mkSubsectionType = oldKey: checkF:

(bikeshedding potential, feel free to dismiss) should this be called mkSectionType? systemd's config format has sections but no "subsections", as far as I understand.
